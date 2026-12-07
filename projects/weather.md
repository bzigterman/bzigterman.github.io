---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 09:09 AM CT, December 07</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-07_1509.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-07_1509_mobile.png" alt="" />
</picture>

Today's high is 41°, which is 21° *colder* than yesterday. Tomorrow is expected to be 2° **warmer** than today.

Currently:

- 35°
- Mostly Cloudy
- 80% humidity
- 13 mph wind
- 74% cloud cover
- 25 AQI 🟩
- 0.04 inches of rain in the past 24 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Mon:  0.00"         32 ------ 41
Tue:  0.00"         32 ------- 43
Wed:  0.00"          33 -------- 46
Thu:  0.13"          33 ----- 41
Fri:  0.00"      28 --------- 42
<b>Sat:  0.20"            37 ----------- 54</b>
<b>Sun:  0.02"           35 ---------- 50</b>
Mon:  0.00"         32 --------- 46
Tue:  0.00"          34 --------- 48
Wed:  0.01"       29 ------------- 49
Thu:  0.00"     25 ---- 32
Fri:  0.00"   23 ------- 34
<b>Sat:  0.00"      27 --------- 41</b>
<b>Sun:  0.00"          34 ------- 44</b>
Mon:  0.00"        31 --------- 44
Tue:  0.02"            36 -------------- 58</code></pre>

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


