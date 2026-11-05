.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23GetFirstTextureCallbackP9RwTexturePv:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
public _Z15GetFirstTextureP15RwTexDictionary
.text segment byte public use32 'CODE'
_Z15GetFirstTextureP15RwTexDictionary:
push ecx
mov ecx, dword ptr [esp + 8]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push offset _Z23GetFirstTextureCallbackP9RwTexturePv
push ecx
mov dword ptr [esp + 0Ch], 0
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
mov eax, dword ptr [esp + 0Ch]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
