.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar13ms_RadarTraceE:byte
extern unk_ba86f4:byte
extern unk_ba8704:byte
extern unk_ba8708:byte
extern unk_ba870c:byte
extern unk_ba8710:byte
extern unk_ba8714:byte
extern unk_ba8715:byte
extern unk_ba8716:byte
extern unk_ba873d:byte
public _ZN6CRadar13SetEntityBlipE9eBlipTypeij12eBlipDisplayPc
public loc_5839b0
public loc_5839d6
public loc_583a11
public loc_583a1b
public loc_583a86
public loc_583a9d
.text segment byte public use32 'CODE'
_ZN6CRadar13SetEntityBlipE9eBlipTypeij12eBlipDisplayPc:
mov al, byte ptr ds:[unk_ba8715]
push esi
xor esi, esi
test al, 2
je short loc_5839d6
xor eax, eax
mov edi, edi
loc_5839b0:
cmp eax, 01B58h
jae near ptr loc_583a9d
mov cl, byte ptr [eax + unk_ba873d]
add eax, 028h
inc esi
test cl, 2
jne short loc_5839b0
cmp esi, 0AFh
jae near ptr loc_583a9d
loc_5839d6:
mov edx, dword ptr [esp + 8]
lea eax, [esi + esi*4]
shl eax, 3
push ebx
mov bl, byte ptr [eax + unk_ba8716]
mov cl, dl
shl cl, 2
xor cl, bl
and cl, 03Ch
xor bl, cl
cmp edx, 2
mov byte ptr [eax + unk_ba8716], bl
mov cl, bl
je short loc_583a11
cmp edx, 1
je short loc_583a11
mov dword ptr [eax + _ZN6CRadar13ms_RadarTraceE], 1
jmp short loc_583a1b
loc_583a11:
mov dword ptr [eax + _ZN6CRadar13ms_RadarTraceE], 7
loc_583a1b:
mov edx, dword ptr [esp + 010h]
mov bl, byte ptr [esp + 018h]
mov dword ptr [eax + unk_ba86f4], edx
mov dl, cl
xor dl, bl
and dl, 3
xor dl, cl
xor ecx, ecx
mov cx, word ptr [eax + unk_ba8704]
db 066h,081h,0F9h,0FEh,0FFh ; cmp cx, 0xfffe
mov dword ptr [eax + unk_ba8708], 03F800000h
mov word ptr [eax + unk_ba870c], 1
mov byte ptr [eax + unk_ba8716], dl
mov byte ptr [eax + unk_ba8714], 0
mov byte ptr [eax + unk_ba8715], 3
mov dword ptr [eax + unk_ba8710], 0
pop ebx
jae short loc_583a86
inc ecx
mov word ptr [eax + unk_ba8704], cx
movzx eax, cx
shl eax, 010h
or eax, esi
pop esi
ret
loc_583a86:
mov word ptr [eax + unk_ba8704], 1
movzx eax, word ptr [eax + unk_ba8704]
shl eax, 010h
or eax, esi
pop esi
ret
loc_583a9d:
or eax, 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
