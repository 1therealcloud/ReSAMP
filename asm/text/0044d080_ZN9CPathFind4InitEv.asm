.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96f02c:byte
public _ZN9CPathFind4InitEv
public loc_44d0a1
.text segment byte public use32 'CODE'
_ZN9CPathFind4InitEv:
xor edx, edx
push esi
mov dword ptr ds:[unk_96f02c], edx
push edi
mov dword ptr [ecx + 03568h], edx
mov byte ptr [ecx + 03C6Ch], dl
lea eax, [ecx + 0924h]
mov esi, 048h
loc_44d0a1:
mov dword ptr [eax - 0120h], edx
mov dword ptr [eax], edx
mov dword ptr [eax + 0120h], edx
mov dword ptr [eax + 0240h], edx
mov dword ptr [eax + 0360h], edx
mov dword ptr [eax + 0480h], edx
mov dword ptr [eax + 0580h], edx
add eax, 4
dec esi
jne short loc_44d0a1
lea edi, [ecx + 03548h]
mov ecx, 8
or eax, 0FFFFFFFFh
rep stosd
pop edi
pop esi
ret
.text ends
end
