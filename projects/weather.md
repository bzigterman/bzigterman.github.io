---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 03:02 AM CT, December 14</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-14_0902.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-14_0902_mobile.png" alt="" />
</picture>

Today's high is 37°, which is 8° *colder* than yesterday. Tomorrow is expected to be 5° *colder* than today.

Currently:

- 37°
- Mostly Cloudy
- 62% humidity
- 9 mph wind
- 68% cloud cover
- 27 AQI 🟩
- 2.83 inches of snow and 0.06 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Mon:  0.41"            30 ----- 37
Tue:  0.02"     18 --------- 32
Wed:  0.00"   14 --------- 30
Thu:  0.23"           28 --- 33
Fri:  0.00"      19 -------- 32
<b>Sat:  0.00"       20 ------- 33</b>
<b>Sun:  0.00"            29 ---- 36</b>
Mon:  0.00"                36 ------- 48
Tue:  0.11"                  39 -------- 53
Wed:  0.11"            30 -------------- 53
Thu:  0.01"       21 ------- 33
Fri:  0.02"   14 ----- 23
<b>Sat:  0.00"   14 ----- 23</b>
<b>Sun:  0.00"      19 ---------- 36</b>
Mon:  0.00"           27 -------- 41</code></pre>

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


