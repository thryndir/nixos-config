{ pkgs, ... }:
{
  systemd.user.services.auto-pw-loopback =
  {
    Unit =
    {
      Description = "Auto start/stop pw-loopback at night";
      After = [ "pipewire.service" "wireplumber.service" ];
    };

    Service = {
      Restart = "always";
      RestartSec = "5s";
      
      ExecStart = let
        startHour = "22";
        endHour = "6";
      in "${pkgs.writeShellScript "auto-pw-loopback" ''
        export PATH=${pkgs.coreutils}/bin:${pkgs.procps}/bin:${pkgs.pipewire}/bin:$PATH
        
        echo "Démarrage du gestionnaire pw-loopback (${startHour}h - ${endHour}h)"

        while true; do
          hour=$(date +%-H)
          
          if [ "$hour" -ge "${startHour}" ] || [ "$hour" -lt "${endHour}" ]; then
            if ! pgrep -x "pw-loopback" > /dev/null; then
              echo "Il est $hour h, lancement de pw-loopback..."
              pw-loopback > /dev/null 2>&1 &
            fi
          else
            if pgrep -x "pw-loopback" > /dev/null; then
              echo "Il est $hour h, arrêt de pw-loopback..."
              pkill -x pw-loopback
            fi
          fi
          sleep 60
        done
      ''}";
    };

    Install =
    {
      WantedBy = [ "default.target" ];
    };
  };
}
