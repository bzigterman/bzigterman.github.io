---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 04:09 PM CT, December 21</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-21_2209.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-21_2209_mobile.png" alt="" />
</picture>

Today's high is 51°, which is 3° *colder* than yesterday. Tomorrow is expected to be 4° **warmer** than today.

Currently:

- 48°
- Clear
- 62% humidity
- 7 mph wind
- 12% cloud cover
- 58 AQI 🟨
- 0.59 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Mon:  0.00"       27 ------------ 51
Tue:  0.04"                 47 --- 54
Wed:  0.80"         31 -------------- 59
Thu:  0.02"      25 --- 31
Fri:  0.00"      26 -------- 41
<b>Sat:  0.00"          32 ------- 47</b>
<b>Sun:  0.00"        30 -------- 46</b>
Mon:  1.33"         31 --- 38
Tue:  0.03"    20 ----- 31
Wed:  0.01"   19 ---- 27
Thu:  0.00"    21 ---- 30
Fri:  0.07"        28 ---- 37
<b>Sat:  0.66"           35 -------- 51</b>
<b>Sun:  0.00"          34 ------ 44</b>
Mon:  0.11"            36 ------------ 60
Tue:  0.02"                      58 ---- 65</code></pre>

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


