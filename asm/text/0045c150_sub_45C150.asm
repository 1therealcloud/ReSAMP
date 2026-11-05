.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_45b730:near
public _sub_45C150
.text segment byte public use32 'CODE'
_sub_45C150:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
mov esi, ecx
push edi
mov byte ptr [esi], 011h
call near ptr sub_45b730
mov ecx, dword ptr [edi + 09C8h]
mov dword ptr [esi + 038h], ecx
mov edx, dword ptr [edi + 09C4h]
pop edi
mov dword ptr [esi + 034h], edx
pop esi
ret 8
db 090h,090h,090h
.text ends
end
