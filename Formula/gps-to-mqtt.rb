class GpsToMqtt < Formula
  desc "Plug-and-play GNSS gateway: NMEA receivers to MQTT, HTTP, gpsd and NMEA"
  homepage "https://github.com/askrejans/gps-to-mqtt"
  version "0.8.3"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://g86racing.com/packages/mac/gps-to-mqtt_#{version}_macos-arm64.tar.gz"
      sha256 "e352efb39d72a4fb6559528028e4fc2fa95c79be3fbd343387c770a5188dd437"
    end
    on_intel do
      url "https://g86racing.com/packages/mac/gps-to-mqtt_#{version}_macos-x86_64.tar.gz"
      sha256 "711166a843d819d367ffb202167cb87e8b4bfcbb1646ae88da023b87dc140d5c"
    end
  end

  def install
    bin.install "gps-to-mqtt"
    (etc/"gps-to-mqtt").mkpath
    etc.install "settings.toml.example" => "gps-to-mqtt/settings.toml.example"
  end

  def caveats
    <<~EOS
      Copy and edit the example config before starting:
        cp #{etc}/gps-to-mqtt/settings.toml.example \\
           #{etc}/gps-to-mqtt/settings.toml
        $EDITOR #{etc}/gps-to-mqtt/settings.toml
    EOS
  end

  service do
    run [opt_bin/"gps-to-mqtt", "--headless",
         "--config", "#{etc}/gps-to-mqtt/settings.toml"]
    keep_alive true
    log_path   var/"log/gps-to-mqtt.log"
    error_log_path var/"log/gps-to-mqtt.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gps-to-mqtt --version")
  end
end
