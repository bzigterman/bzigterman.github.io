---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 04:25 AM CT, December 11</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-11_1025.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-11_1025_mobile.png" alt="" />
</picture>

Today's high is 48°, which is 4° **warmer** than yesterday. Tomorrow is expected to be 6° **warmer** than today.

Currently:

- 30°
- Clear
- 86% humidity
- 6 mph wind
- 0% cloud cover
- 51 AQI 🟨
- 0.26 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Fri:  0.00"       30 -------------- 48
<b>Sat:  0.17"              39 ----------- 54</b>
<b>Sun:  0.12"             38 --------- 49</b>
Mon:  0.08"       30 ------ 38
Tue:  0.00"    26 --------- 38
Wed:  0.00"     28 ----------- 42
Thu:  0.00"       30 -------- 41
Fri:  0.45"      29 --------- 41
<b>Sat:  0.00"        32 ----------- 46</b>
<b>Sun:  0.00"           36 -------------- 53</b>
Mon:  0.66"              40 ---------- 52
Tue:  0.07"             38 - 40
Wed:  0.02"           36 ------- 44
Thu:  0.59"              39 --------- 51
Fri:  0.05"     28 ----------------- 50</code></pre>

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


