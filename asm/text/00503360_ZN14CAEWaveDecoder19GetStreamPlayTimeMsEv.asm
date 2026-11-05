.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream18GetCurrentPositionEv:near
extern __ftol2:near
extern unk_858c4c:byte
extern unk_858c54:byte
public _ZN14CAEWaveDecoder19GetStreamPlayTimeMsEv
public loc_503388
public loc_5033a0
public loc_5033b1
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoder19GetStreamPlayTimeMsEv:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
je short loc_5033b1
mov ecx, dword ptr [esi + 0Ch]
call near ptr _ZN13CAEDataStream18GetCurrentPositionEv
sub eax, 02Ch
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_503388
fadd dword ptr ds:[unk_858c54]
loc_503388:
mov eax, dword ptr [esi + 028h]
shl eax, 2
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_5033a0
fadd dword ptr ds:[unk_858c54]
loc_5033a0:
fdivp st(1), st(0)
pop esi
fmul dword ptr ds:[unk_858c4c]
add esp, 4
jmp near ptr __ftol2
loc_5033b1:
or eax, 0FFFFFFFFh
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
