.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _longjmp:near
extern sub_7d3590:near
public sub_7d3550
public loc_7d357d
.text segment byte public use32 'CODE'
sub_7d3550:
mov eax, dword ptr [esp + 8]
sub esp, 054h
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push esi
mov esi, dword ptr [esp + 05Ch]
push eax
push ecx
push esi
call near ptr sub_7d3590
mov eax, dword ptr [esi + 040h]
add esp, 0Ch
test eax, eax
je short loc_7d357d
lea edx, [esp + 4]
push edx
push esi
call eax
add esp, 8
loc_7d357d:
push 1
push esi
call near ptr _longjmp
pop esi
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
