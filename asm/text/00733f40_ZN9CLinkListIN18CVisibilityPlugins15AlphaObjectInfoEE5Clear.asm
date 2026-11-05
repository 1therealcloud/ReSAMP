.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE5ClearEv
public loc_733f50
public loc_733f7d
.text segment byte public use32 'CODE'
_ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE5ClearEv:
mov eax, dword ptr [ecx + 010h]
push esi
lea esi, [ecx + 014h]
cmp eax, esi
je short loc_733f7d
push ebx
lea edx, [ecx + 028h]
push edi
loc_733f50:
mov edi, dword ptr [eax + 010h]
mov ebx, dword ptr [eax + 0Ch]
mov dword ptr [edi + 0Ch], ebx
mov edi, dword ptr [eax + 0Ch]
mov ebx, dword ptr [eax + 010h]
mov dword ptr [edi + 010h], ebx
mov edi, dword ptr [edx + 010h]
mov dword ptr [eax + 010h], edi
mov edi, dword ptr [edx + 010h]
mov dword ptr [edi + 0Ch], eax
mov dword ptr [eax + 0Ch], edx
mov dword ptr [edx + 010h], eax
mov eax, dword ptr [ecx + 010h]
cmp eax, esi
jne short loc_733f50
pop edi
pop ebx
loc_733f7d:
pop esi
ret
db 090h
.text ends
end
