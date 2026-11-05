.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPool_CustomEnvMapPipeMatData__release
public loc_5d91ad
.text segment byte public use32 'CODE'
CPool_CustomEnvMapPipeMatData__release:
mov edx, dword ptr [esp + 4]
push ebx
sub edx, dword ptr [ecx]
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop ebx
jge short loc_5d91ad
mov dword ptr [ecx + 0Ch], edx
loc_5d91ad:
ret 4
.text ends
end
