randomize();

inited = false;
enemyspawntime = 23; //20
enemyspawntimer = enemyspawntime;

global.freeze = false;
global.dizzy = 0;
//global.wave = 1; //unused
global.kills = 0;
global.alive = true;

clicked = false;

scorerendery = 119;
drawdizzy = true;

//font stuff
mapstring = "0123456789";
numberfont = font_add_sprite_ext(spr_numbers,mapstring,false,1);

draw_set_font(numberfont);