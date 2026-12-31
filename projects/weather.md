---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 12:52 AM CT, December 31</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-31_0652.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-31_0652_mobile.png" alt="" />
</picture>

Today's high is 37°, which is 5° *colder* than yesterday. Tomorrow is expected to be 12° **warmer** than today.

Currently:

- 24°
- Misty
- 100% humidity
- 6 mph wind
- 78% cloud cover
- 58 AQI 🟨

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.00"   24 -------- 37
Fri:  0.00"        31 ----------- 49
<b>Sat:  0.00"           37 ------ 46</b>
<b>Sun:  0.00"          35 ------ 45</b>
Mon:  0.13"              42 ---- 47
Tue:  0.11"                44 -- 48
Wed:  0.07"                 46 ------ 55
Thu:  0.00"                45 ------- 56
Fri:  0.04"                   49 ------- 60
<b>Sat:  0.03"                     52 ----- 60</b>
<b>Sun:  0.13"                   49 ------ 59</b>
Mon:  0.57"              42 ----- 49
Tue:  0.09"          34 ---- 42
Wed:  0.00"       30 --- 35
Thu:  0.00"      28 ----- 36</code></pre>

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




