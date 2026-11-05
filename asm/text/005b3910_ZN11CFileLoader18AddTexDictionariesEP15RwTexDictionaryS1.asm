.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern sub_5b38f0:near
public _ZN11CFileLoader18AddTexDictionariesEP15RwTexDictionaryS1_
.text segment byte public use32 'CODE'
_ZN11CFileLoader18AddTexDictionariesEP15RwTexDictionaryS1_:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push eax
push offset sub_5b38f0
push ecx
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
