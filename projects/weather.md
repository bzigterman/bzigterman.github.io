---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 01:10 PM CT, December 23</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-23_1910.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-23_1910_mobile.png" alt="" />
</picture>

Today's high is 58°, which is 1° *colder* than yesterday. Tomorrow is expected to be 29° *colder* than today.

Currently:

- 58°
- Drizzle and Breezy
- 88% humidity
- 15 mph wind
- 100% cloud cover
- 30 AQI 🟩
- 0.26 inches of rain in the past 24 hours
- 0.38 inches of snow and 0.13 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Wed:  0.80"         29 ----------------- 58
Thu:  0.03"   20 ------ 29
Fri:  0.00"   20 ----------- 39
<b>Sat:  0.00"            34 ----- 44</b>
<b>Sun:  0.00"         29 ------- 42</b>
Mon:  0.00"          31 ------ 41
Tue:  0.00"         29 ------- 41
Wed:  0.00"       27 ------ 36
Thu:  0.00"       26 ------- 39
Fri:  0.06"         29 ------- 42
<b>Sat:  0.70"              39 --- 44</b>
<b>Sun:  0.48"         30 -------- 44</b>
Mon:  0.00"         29 ---- 37
Tue:  0.00"         29 --------- 45
Wed:  0.29"         30 ----- 39
Thu:  0.70"           33 ------------- 55</code></pre>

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


