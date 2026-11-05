.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream10FillBufferEPvj:near
public _vorbisReadCB
public loc_50258b
.text segment byte public use32 'CODE'
_vorbisReadCB:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
jne short loc_50258b
xor eax, eax
ret
loc_50258b:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, esi
imul eax, dword ptr [esp + 010h]
push eax
push edx
call near ptr _ZN13CAEDataStream10FillBufferEPvj
xor edx, edx
div esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
