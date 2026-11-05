.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_45b730:near
public _sub_45C1B0
.text segment byte public use32 'CODE'
_sub_45C1B0:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
mov esi, ecx
push edi
mov byte ptr [esi], 010h
call near ptr sub_45b730
mov ecx, dword ptr [edi + 084Ch]
pop edi
mov dword ptr [esi + 034h], ecx
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
