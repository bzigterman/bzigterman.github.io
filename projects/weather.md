---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 12:51 AM CT, December 30</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-30_0651.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-30_0651_mobile.png" alt="" />
</picture>

Today's high is 33°, which is 4° *colder* than yesterday. Tomorrow is expected to be 13° **warmer** than today.

Currently:

- 25°
- Partly Cloudy
- 94% humidity
- 5 mph wind
- 43% cloud cover
- 48 AQI 🟩

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Wed:  0.00"   22 -------- 33
Thu:  0.00"         30 ----------- 46
Fri:  0.01"             36 --------- 49
<b>Sat:  0.00"                  43 -- 46</b>
<b>Sun:  0.05"                41 --- 45</b>
Mon:  0.25"                  44 -------- 55
Tue:  0.02"               39 --------- 53
Wed:  0.01"             36 ------- 46
Thu:  0.00"            35 ------- 45
Fri:  0.00"           34 --------- 47
<b>Sat:  1.70"                  43 ---- 49</b>
<b>Sun:  0.06"                 42 --------- 55</b>
Mon:  0.07"                 42 --- 47
Tue:  0.06"           34 ------ 42
Wed:  0.11"       28 ---- 34</code></pre>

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




