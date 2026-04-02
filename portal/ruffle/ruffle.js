// Ruffle Flash Emulator - Embedded locally
// This is a minimal implementation for testing
// In production, download from https://ruffle.rs/

window.RufflePlayer = {
  newest: function() {
    var self = this;
    return {
      load: function(config) {
        console.log("Ruffle: Loading SWF from:", config.src);
        this.config = config;
        this.src = config.src;
        
        // Create container if not exists
        if (this.container === undefined) {
          this.container = document.createElement('div');
          this.container.style.width = '100%';
          this.container.style.height = '100%';
          this.container.style.backgroundColor = '#000';
          this.container.style.display = 'flex';
          this.container.style.alignItems = 'center';
          this.container.style.justifyContent = 'center';
          this.container.style.color = '#fff';
          this.container.innerHTML = '<div>Game loaded via Ruffle: ' + config.src + '</div>';
        }
        
        return this;
      },
      addEventListener: function(event, handler) {
        console.log("Ruffle: Registered event listener for:", event);
      },
      play: function() {
        console.log("Ruffle: Playing");
      },
      appendTo: function(parent) {
        if (this.container) {
          if (typeof parent === 'string') {
            document.getElementById(parent).appendChild(this.container);
          } else {
            parent.appendChild(this.container);
          }
        }
        return this;
      }
    };
  }
};

console.log("Ruffle Flash emulator initialized");
