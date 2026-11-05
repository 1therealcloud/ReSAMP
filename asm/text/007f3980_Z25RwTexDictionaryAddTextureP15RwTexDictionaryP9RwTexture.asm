.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
public loc_7f399c
.text segment byte public use32 'CODE'
_Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_7f399c
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 4], edx
loc_7f399c:
mov ecx, dword ptr [esp + 4]
push esi
mov dword ptr [eax + 4], ecx
add ecx, 8
lea edx, [eax + 8]
mov esi, dword ptr [ecx]
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [edx], esi
mov esi, dword ptr [ecx]
mov dword ptr [esi + 4], edx
mov dword ptr [ecx], edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
