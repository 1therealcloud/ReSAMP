.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream10FillBufferEPvj:near
public _85F0BC_IStream__Read
.text segment byte public use32 'CODE'
_85F0BC_IStream__Read:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push eax
push ecx
mov ecx, dword ptr [esp + 0Ch]
call near ptr _ZN13CAEDataStream10FillBufferEPvj
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx], eax
xor eax, eax
ret 010h
db 090h,090h
.text ends
end
