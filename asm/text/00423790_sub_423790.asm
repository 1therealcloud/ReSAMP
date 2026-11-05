.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
extern sub_423000:near
public sub_423790
public loc_4237a5
public loc_4237d6
.text segment byte public use32 'CODE'
sub_423790:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_4237d6
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_4237a5:
fld dword ptr [esi + 03F0h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 03ECh]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
push esi
fstp dword ptr [esi + 09B4h]
call near ptr sub_423000
add esp, 0Ch
pop esi
ret
loc_4237d6:
add eax, 030h
jmp short loc_4237a5
db 090h,090h,090h,090h,090h
.text ends
end
