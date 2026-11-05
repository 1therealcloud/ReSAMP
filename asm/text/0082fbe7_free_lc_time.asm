.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public __free_lc_time
public loc_82fd75
.text segment byte public use32 'CODE'
__free_lc_time:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je near ptr loc_82fd75
push dword ptr [esi + 4]
call near ptr _free
push dword ptr [esi + 8]
call near ptr _free
push dword ptr [esi + 0Ch]
call near ptr _free
push dword ptr [esi + 010h]
call near ptr _free
push dword ptr [esi + 014h]
call near ptr _free
push dword ptr [esi + 018h]
call near ptr _free
push dword ptr [esi]
call near ptr _free
push dword ptr [esi + 020h]
call near ptr _free
push dword ptr [esi + 024h]
call near ptr _free
push dword ptr [esi + 028h]
call near ptr _free
push dword ptr [esi + 02Ch]
call near ptr _free
push dword ptr [esi + 030h]
call near ptr _free
push dword ptr [esi + 034h]
call near ptr _free
push dword ptr [esi + 01Ch]
call near ptr _free
push dword ptr [esi + 038h]
call near ptr _free
push dword ptr [esi + 03Ch]
call near ptr _free
add esp, 040h
push dword ptr [esi + 040h]
call near ptr _free
push dword ptr [esi + 044h]
call near ptr _free
push dword ptr [esi + 048h]
call near ptr _free
push dword ptr [esi + 04Ch]
call near ptr _free
push dword ptr [esi + 050h]
call near ptr _free
push dword ptr [esi + 054h]
call near ptr _free
push dword ptr [esi + 058h]
call near ptr _free
push dword ptr [esi + 05Ch]
call near ptr _free
push dword ptr [esi + 060h]
call near ptr _free
push dword ptr [esi + 064h]
call near ptr _free
push dword ptr [esi + 068h]
call near ptr _free
push dword ptr [esi + 06Ch]
call near ptr _free
push dword ptr [esi + 070h]
call near ptr _free
push dword ptr [esi + 074h]
call near ptr _free
push dword ptr [esi + 078h]
call near ptr _free
push dword ptr [esi + 07Ch]
call near ptr _free
add esp, 040h
push dword ptr [esi + 080h]
call near ptr _free
push dword ptr [esi + 084h]
call near ptr _free
push dword ptr [esi + 088h]
call near ptr _free
push dword ptr [esi + 08Ch]
call near ptr _free
push dword ptr [esi + 090h]
call near ptr _free
push dword ptr [esi + 094h]
call near ptr _free
push dword ptr [esi + 098h]
call near ptr _free
push dword ptr [esi + 09Ch]
call near ptr _free
push dword ptr [esi + 0A0h]
call near ptr _free
push dword ptr [esi + 0A4h]
call near ptr _free
push dword ptr [esi + 0A8h]
call near ptr _free
add esp, 02Ch
loc_82fd75:
pop esi
ret
.text ends
end
