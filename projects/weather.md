---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 07:22 PM CT, December 25</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-26_0122.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-26_0122_mobile.png" alt="" />
</picture>

Today's high is 38°, which is 10° **warmer** than yesterday. Tomorrow is expected to be 8° **warmer** than today.

Currently:

- 32°
- Clear
- 69% humidity
- 14 mph wind
- 0% cloud cover
- 44 AQI 🟩
- 0.03 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Fri:  0.00"   21 ----------- 38
<b>Sat:  0.00"            34 -------- 46</b>
<b>Sun:  0.03"           33 ------- 43</b>
Mon:  0.00"           32 ----- 41
Tue:  0.00"          31 -------- 43
Wed:  0.00"         30 -------- 42
Thu:  0.00"            34 ---------- 49
Fri:  0.00"             35 ------- 46
<b>Sat:  0.00"           33 ------ 42</b>
<b>Sun:  0.36"             35 ----- 44</b>
Mon:  0.60"                 42 --------- 55
Tue:  0.05"             36 -------- 48
Wed:  0.01"             36 - 38
Thu:  0.00"              38 ---- 43
Fri:  0.22"              38 ---- 43
<b>Sat:  0.28"               39 - 41</b></code></pre>

The current weather is posted regularly on Mastodon <a rel="me" href="https://mastodon.social/@ChampaignWeather">@ChampaignWeather@mastodon.social</a>

## [Compare Forecast Models »]({{ site.baseurl }}/projects/weather/forecasts)



## Temperature History

<iframe src="/interactive/champaign_weather_year.html" width="100%" height="500"> 
</iframe>

The chart above is my attempt at recreating the classic [*New York Times* weather chart](https://www.nytimes.com/interactive/2016/02/18/upshot/the-times-classic-weather-chart-now-online-with-3000-cities.html), which was [highlighted by Ed Tufte](https://www.edwardtufte.com/bboard/q-and-a-fetch-msg?msg_id=00014g) in his book *The Visual Display of Quantitative Information*.

## [Seasonal Forecast »]({{ site.baseurl }}/projects/weather/seasonal)

<picture>
  <source srcset="{{ site.baseurl }}/plots/temp_history.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/temp_history_mobile.png" alt="" />
</picture>

## [Soil »]({{ site.baseurl }}/projects/weather/soil)

## Severe Thunderstorm Outlook

![](https://www.spc.noaa.gov/products/activity_loop.gif)

<p class="updated_time">Source: <a href="https://www.spc.noaa.gov">NOAA/NWS Storm Prediction Center</a>.</p> 


## Winter Storm Severity Index

![](https://www.wpc.ncep.noaa.gov/wwd/wssi/images/WSSI_Overall_CONUS.png)

<p class="updated_time">Source: <a href="https://www.wpc.ncep.noaa.gov/wwd/wssi/wssi.php">NOAA/NWS Weather Prediction Center</a>.</p> 


