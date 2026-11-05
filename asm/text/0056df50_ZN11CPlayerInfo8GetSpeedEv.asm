.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CPlayerInfo8GetSpeedEv
public loc_56df85
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo8GetSpeedEv:
mov eax, dword ptr [ecx]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push esi
je short loc_56df85
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_56df85
mov eax, dword ptr [esp + 8]
add ecx, 044h
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 4
loc_56df85:
add eax, 044h
mov edx, eax
mov esi, dword ptr [edx]
mov eax, dword ptr [esp + 8]
mov ecx, eax
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
