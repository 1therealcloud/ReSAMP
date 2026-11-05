.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d21c0
public loc_7d21ec
.text segment byte public use32 'CODE'
sub_7d21c0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d21ec
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d21ec
mov edx, dword ptr [esp + 0Ch]
push esi
lea ecx, [eax + 044h]
mov esi, dword ptr [edx]
mov dword ptr [ecx], esi
pop esi
mov dl, byte ptr [edx + 4]
mov byte ptr [ecx + 4], dl
mov ecx, dword ptr [eax + 8]
or ecx, 2
mov dword ptr [eax + 8], ecx
loc_7d21ec:
ret
db 090h,090h,090h
.text ends
end
