.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:near
public sub_5b38f0
.text segment byte public use32 'CODE'
sub_5b38f0:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push esi
push eax
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
