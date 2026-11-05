.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858c4c:byte
extern unk_858c54:byte
public _ZN14CAEWaveDecoder17GetStreamLengthMsEv
public loc_503328
public loc_503340
public loc_503350
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoder17GetStreamLengthMsEv:
push ecx
mov al, byte ptr [ecx + 8]
test al, al
je short loc_503350
mov eax, dword ptr [ecx + 038h]
fild dword ptr [ecx + 038h]
test eax, eax
jge short loc_503328
fadd dword ptr ds:[unk_858c54]
loc_503328:
mov ecx, dword ptr [ecx + 028h]
shl ecx, 2
test ecx, ecx
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_503340
fadd dword ptr ds:[unk_858c54]
loc_503340:
fdivp st(1), st(0)
fmul dword ptr ds:[unk_858c4c]
add esp, 4
jmp near ptr __ftol2
loc_503350:
or eax, 0FFFFFFFFh
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
