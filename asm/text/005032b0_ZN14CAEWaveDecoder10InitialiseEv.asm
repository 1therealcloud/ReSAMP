.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream10FillBufferEPvj:near
public _ZN14CAEWaveDecoder10InitialiseEv
public loc_5032ee
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoder10InitialiseEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
push 02Ch
lea eax, [esi + 010h]
push eax
mov byte ptr [esi + 8], 0
call near ptr _ZN13CAEDataStream10FillBufferEPvj
cmp eax, 02Ch
jne short loc_5032ee
cmp word ptr [esi + 032h], 010h
jne short loc_5032ee
cmp word ptr [esi + 026h], 2
jne short loc_5032ee
mov edx, dword ptr [esi]
mov ecx, esi
mov byte ptr [esi + 8], 1
call dword ptr [edx + 8]
cmp eax, 01B58h
jge short loc_5032ee
mov byte ptr [esi + 8], 0
loc_5032ee:
mov al, byte ptr [esi + 8]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
