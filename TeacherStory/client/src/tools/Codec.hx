package tools;

class Codec {
	static var IDCHARS = "$uasxIIntfo";
	static var BASE64 = ":_abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";

	var str:String;
	var key:String;
	var ikey:Int;
	var pkey:Int;
	var crc:Int;

	public function new(key:String) {
		this.key = key;
		ikey = 0;
		for (i in 0...key.length) {
			ikey *= 51;
			ikey += key.charCodeAt(i);
			ikey = ikey & 0xFFFFFFFF;
		}
	}

	function makeCrcString() {
		return BASE64.charAt(crc & 63) + BASE64.charAt((crc >> 6) & 63) + BASE64.charAt((crc >> 12) & 63) + BASE64.charAt((crc >> 18) & 63) + BASE64.charAt((crc >> 24) & 63);
	}

	public function encode(o:Dynamic):String {
		pkey = 0;
		crc = 0;
		str = "";
		encodeAny(o);
		str += makeCrcString();
		return str;
	}

	public function decode(s:String):Dynamic {
		pkey = 0;
		crc = 0;
		str = s;
		var o = decodeAny();
		var c = makeCrcString();
		if (str != c)
			throw "Decode CRC error : " + str + " != " + c + " (o=" + o + ")";
		return o;
	}

	function writeStr(s:String) {
		for (i in 0...s.length)
			writeChar(s.charAt(i));
	}

	function writeChar(c:String) {
		var p = BASE64.indexOf(c);
		if (p == -1) {
			str += c;
			return;
		} else {
			var out = p ^ ((ikey >> pkey) & 63);
			crc *= 51;
			crc += out;
			crc = crc ^ 0xFFFFFFFF;
			str += BASE64.charAt(out);
		}
		pkey += 6;
		if (pkey >= 28)
			pkey -= 28;
	}

	function readChar():String {
		var cc = str.charAt(0);
		var c = BASE64.indexOf(cc);
		str = str.substr(1);
		if (c == -1)
			return cc;
		crc *= 51;
		crc += c;
		crc = crc ^ 0xFFFFFFFF;
		c = c ^ ((ikey >> pkey) & 63);
		pkey += 6;
		if (pkey >= 28)
			pkey -= 28;
		return BASE64.charAt(c);
	}

	function readStr():String {
		var s = "";
		while (true) {
			var c = readChar();
			if (c == null)
				return null;
			if (c == ":")
				break;
			s += c;
		}
		return s;
	}

	function encodeArray(o:Array<Dynamic>) {
		writeStr(Std.string(o.length));
		writeStr(":");
		for (v in o)
			encodeAny(v);
	}

	function encodeObject(o:Dynamic) {
		for (f in Reflect.fields(o)) {
			writeStr(f);
			writeStr(":");
			encodeAny(Reflect.field(o, f));
		}
		writeStr(":");
	}

	function encodeAny(o:Dynamic) {
		if (o == null)
			writeStr(IDCHARS.charAt(1));
		else if (Std.isOfType(o, Array)) {
			writeStr(IDCHARS.charAt(2));
			encodeArray(cast o);
		} else {
			var t = Type.typeof(o);
			switch (t) {
				case TClass(c):
					if (c == String) {
						writeStr(IDCHARS.charAt(3));
						writeStr(cast(o, String));
						writeStr(":");
					} else {
						writeStr(IDCHARS.charAt(10));
						encodeObject(o);
					}
				case TInt | TFloat:
					var n:Int = cast o;
					writeStr(IDCHARS.charAt(7));
					if (n < 0)
						writeStr(IDCHARS.charAt(1));
					writeStr(Std.string(Math.abs(n)));
					writeStr(":");
				case TBool:
					if (cast(o, Bool) == true)
						writeStr(IDCHARS.charAt(8));
					else
						writeStr(IDCHARS.charAt(9));
				default:
					writeStr(IDCHARS.charAt(10));
					encodeObject(o);
			}
		}
	}

	function decodeArray():Array<Dynamic> {
		var n = Std.parseInt(readStr());
		var a = new Array<Dynamic>();
		for (i in 0...n)
			a.push(decodeAny());
		return a;
	}

	function decodeObject():Dynamic {
		var o:Dynamic = {};
		while (true) {
			var k = readStr();
			if (k == null)
				return null;
			if (k == "")
				break;
			var v = decodeAny();
			Reflect.setField(o, k, v);
		}
		return o;
	}

	function decodeAny():Dynamic {
		var c = readChar();
		if (c == IDCHARS.charAt(1)) return null;
		if (c == IDCHARS.charAt(2)) return decodeArray();
		if (c == IDCHARS.charAt(3)) return readStr();
		if (c == IDCHARS.charAt(7)) {
			var neg = readChar();
			var s = readStr();
			var n:Null<Int>;
			if (neg == IDCHARS.charAt(1))
				n = -Std.parseInt(s);
			else
				n = Std.parseInt(neg + s);
			return n;
		}
		if (c == IDCHARS.charAt(8)) return true;
		if (c == IDCHARS.charAt(9)) return false;
		if (c == IDCHARS.charAt(10)) return decodeObject();
		return null;
	}

	// Static API used by TeacherStory Manager
	static var _instance:Codec = new Codec("CukTaijEt7");

	public static function getData(key:String):Dynamic {
		// Read from flashVars parameter
		try {
			var params = flash.Lib.current.stage.loaderInfo.parameters;
			var raw:String = Reflect.field(params, key);
			if (raw != null && raw.length > 0) {
				return _instance.decode(raw);
			}
		} catch (e:Dynamic) {}
		// Return null if no data (will be handled by caller)
		return null;
	}

	public static function load(url:String, params:Dynamic, onData:Dynamic->Void, ?onError:Dynamic->Void, retries:Int = 5):Void {
		var req = new flash.net.URLRequest(url);
		req.method = flash.net.URLRequestMethod.POST;

		if (params != null) {
			var vars = new flash.net.URLVariables();
			var encoded = _instance.encode(params);
			Reflect.setField(vars, "d", encoded);
			req.data = vars;
		}

		var loader = new flash.net.URLLoader();
		loader.addEventListener(flash.events.Event.COMPLETE, function(e:Dynamic) {
			try {
				var data = _instance.decode(loader.data);
				if (onData != null)
					onData(data);
			} catch (err:Dynamic) {
				if (onError != null)
					onError(err);
			}
		});
		loader.addEventListener(flash.events.IOErrorEvent.IO_ERROR, function(e:Dynamic) {
			if (retries > 0) {
				haxe.Timer.delay(function() {
					load(url, params, onData, onError, retries - 1);
				}, 2000);
			} else if (onError != null) {
				onError(e);
			}
		});
		loader.load(req);
	}
}
