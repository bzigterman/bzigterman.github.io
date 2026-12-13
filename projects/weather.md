---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 10:14 AM CT, December 13</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-13_1614.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-13_1614_mobile.png" alt="" />
</picture>

Today's high is 45°, which is 13° *colder* than yesterday. Tomorrow is expected to be 7° *colder* than today.

Currently:

- 37°
- Partly Cloudy
- 74% humidity
- 4 mph wind
- 46% cloud cover
- 26 AQI 🟩
- 0.01 inches of rain in the past 24 hours
- 2.87 inches of snow expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;"><b>Sun:  0.00"             31 ---------- 45</b>
Mon:  0.41"           28 ------- 38
Tue:  0.00"     20 --------- 32
Wed:  0.00"   18 ------------- 35
Thu:  0.10"              32 --- 36
Fri:  0.00"         26 ------- 35
<b>Sat:  0.00"         26 ------ 34</b>
<b>Sun:  0.00"          27 ---------- 41</b>
Mon:  0.00"              32 ---------- 46
Tue:  0.06"                    40 ------ 48
Wed:  0.46"                 37 --------- 48
Thu:  1.44"              32 --- 37
Fri:  0.00"           28 --------- 40
<b>Sat:  0.12"             31 -------- 42</b>
<b>Sun:  0.04"         25 ---- 31</b>
Mon:  0.00"     20 ------- 29</code></pre>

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


