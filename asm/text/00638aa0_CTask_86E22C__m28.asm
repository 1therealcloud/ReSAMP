.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_633010:near
extern sub_6330b0:near
public CTask_86E22C__m28
.text segment byte public use32 'CODE'
CTask_86E22C__m28:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_6330b0
push edi
mov ecx, esi
call near ptr sub_633010
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
