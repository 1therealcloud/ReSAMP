.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
public __rwStreamWriteVersionedChunkHeader
.text segment byte public use32 'CODE'
__rwStreamWriteVersionedChunkHeader:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 4], ecx
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
lea edx, [eax + 010000h]
and eax, 03Fh
shl edx, 0Eh
and edx, 0FFC00000h
push 0Ch
shl eax, 010h
or edx, eax
mov eax, dword ptr [esp + 024h]
and eax, 0FFFFh
push ecx
or edx, eax
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 018h]
push edx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
