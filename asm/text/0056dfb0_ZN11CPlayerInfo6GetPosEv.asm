.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CPlayerInfo6GetPosEv
public loc_56dfd4
public loc_56dfd9
public loc_56dfe5
public loc_56dfe8
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo6GetPosEv:
mov eax, dword ptr [ecx]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push esi
je short loc_56dfd9
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_56dfd9
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_56dfd4
lea ecx, [eax + 030h]
jmp short loc_56dfe8
loc_56dfd4:
add ecx, 4
jmp short loc_56dfe8
loc_56dfd9:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_56dfe5
add ecx, 030h
jmp short loc_56dfe8
loc_56dfe5:
lea ecx, [eax + 4]
loc_56dfe8:
mov esi, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
