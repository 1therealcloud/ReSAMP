.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTrain13aStationCoorsE:byte
extern _ZN8CFileMgr8LoadFileEPKcPhiS1_:near
extern _ZdaPv:near
extern _Znaj:near
extern __ftol2:near
extern _eh_handler_6f55d0:near
extern aD:byte
extern aFFFD:byte
extern aProcessed:byte
extern dummy_6F5370:near
extern fZero:byte
extern gString:byte
extern mode:byte
extern sscanf:near
extern unk_858b3c:byte
extern unk_858c48:byte
extern unk_859000:byte
extern vector_constructor_403D60:near
public _ZN6CTrain25ReadAndInterpretTrackFileEPcPP10CTrainNodePiPfi
public loc_6f5632
public loc_6f5640
public loc_6f5670
public loc_6f5680
public loc_6f5688
public loc_6f56cc
public loc_6f56f0
public loc_6f5700
public loc_6f570c
public loc_6f57bd
public loc_6f57d7
public loc_6f57e1
public loc_6f5801
public loc_6f58b0
.text segment byte public use32 'CODE'
_ZN6CTrain25ReadAndInterpretTrackFileEPcPP10CTrainNodePiPfi:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6f55d0
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
mov ecx, dword ptr [eax]
sub esp, 024h
test ecx, ecx
push ebp
push esi
push edi
jne near ptr loc_6f57e1
push ebx
push 0B530h
call near ptr _Znaj
mov ecx, dword ptr [esp + 048h]
push offset mode
mov ebx, eax
push 0B530h
push ebx
push ecx
call near ptr _ZN8CFileMgr8LoadFileEPKcPhiS1_
mov cl, byte ptr [ebx]
add esp, 014h
xor ebp, ebp
xor esi, esi
cmp cl, 0Ah
je short loc_6f5640
mov edx, offset gString
mov eax, ebx
sub edx, ebx
loc_6f5632:
inc esi
mov byte ptr [edx + eax*1], cl
mov cl, byte ptr [eax + 1]
inc ebp
inc eax
cmp cl, 0Ah
jne short loc_6f5632
loc_6f5640:
mov byte ptr [esi + gString], 0
inc ebp
mov edi, offset gString
mov esi, offset aProcessed
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_6f5688
mov al, byte ptr [ebx + ebp*1]
xor ecx, ecx
cmp al, 0Ah
je short loc_6f5680
jmp short loc_6f5670
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_6f5670:
mov byte ptr [ecx + gString], al
mov al, byte ptr [ebx + ebp*1 + 1]
inc ecx
inc ebp
cmp al, 0Ah
jne short loc_6f5670
loc_6f5680:
mov byte ptr [ecx + gString], 0
inc ebp
loc_6f5688:
mov esi, dword ptr [esp + 04Ch]
push esi
push offset aD
push offset gString
call near ptr sscanf
mov esi, dword ptr [esi]
lea eax, [esi + esi*4]
shl eax, 1
push eax
call near ptr _Znaj
mov edi, eax
add esp, 010h
mov dword ptr [esp + 024h], edi
xor eax, eax
cmp edi, eax
mov dword ptr [esp + 03Ch], eax
je short loc_6f56cc
push offset dummy_6F5370
push esi
push 0Ah
push edi
call near ptr vector_constructor_403D60
mov eax, edi
loc_6f56cc:
mov edi, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [edi], eax
mov eax, dword ptr [ecx]
xor esi, esi
cmp eax, esi
mov dword ptr [esp + 020h], esi
jle near ptr loc_6f57d7
mov dword ptr [esp + 01Ch], offset _ZN6CTrain13aStationCoorsE
mov edi, edi
loc_6f56f0:
mov al, byte ptr [ebx + ebp*1]
cmp al, 0Ah
je short loc_6f570c
mov ecx, offset gString
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f5700:
mov byte ptr [ecx], al
mov al, byte ptr [ebx + ebp*1 + 1]
inc ecx
inc ebp
cmp al, 0Ah
jne short loc_6f5700
loc_6f570c:
lea edx, [esp + 024h]
push edx
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 01Ch]
push edx
push offset aFFFD
push offset gString
inc ebp
call near ptr sscanf
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859000]
add esp, 018h
call near ptr __ftol2
mov ecx, dword ptr [edi]
mov word ptr [esi + ecx*1], ax
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov edx, dword ptr [edi]
mov word ptr [esi + edx*1 + 2], ax
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, dword ptr [edi]
mov word ptr [esi + ecx*1 + 4], ax
mov eax, dword ptr [esp + 054h]
test eax, eax
jne short loc_6f57bd
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_6f57bd
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 028h]
mov edx, eax
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 030h]
add eax, 0Ch
mov dword ptr [edx + 8], ecx
mov dword ptr [esp + 01Ch], eax
loc_6f57bd:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 04Ch]
mov ecx, dword ptr [edx]
inc eax
add esi, 0Ah
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl near ptr loc_6f56f0
loc_6f57d7:
push ebx
call near ptr _ZdaPv
add esp, 4
pop ebx
loc_6f57e1:
mov eax, dword ptr [esp + 048h]
fld dword ptr ds:[fZero]
cmp dword ptr [eax], 0
jle near ptr loc_6f58b0
mov ecx, dword ptr [esp + 044h]
mov esi, dword ptr [ecx]
mov ebp, 1
xor edi, edi
loc_6f5801:
fld dword ptr ds:[unk_858b3c]
fmul st(0), st(1)
call near ptr __ftol2
mov edx, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 048h]
mov word ptr [edi + esi*1 + 6], ax
mov esi, dword ptr [edx]
movsx eax, word ptr [edi + esi*1 + 2]
mov ecx, dword ptr [ecx]
mov dword ptr [esp + 020h], eax
mov eax, ebp
cdq
fild dword ptr [esp + 020h]
idiv ecx
fmul dword ptr ds:[unk_858c48]
add edi, 0Ah
inc ebp
lea edx, [edx + edx*4]
lea eax, [esi + edx*2]
movsx edx, word ptr [eax + 2]
movsx eax, word ptr [eax]
mov dword ptr [esp + 020h], edx
movsx edx, word ptr [edi + esi*1 - 0Ah]
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr ds:[unk_858c48]
lea edx, [ebp - 1]
cmp edx, ecx
fsubp st(1), st(0)
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
faddp st(1), st(0)
jl near ptr loc_6f5801
mov eax, dword ptr [esp + 04Ch]
pop edi
fstp dword ptr [eax]
pop esi
pop ebp
mov ecx, dword ptr [esp + 024h]
mov dword ptr fs:[0], ecx
add esp, 030h
ret
loc_6f58b0:
mov ecx, dword ptr [esp + 04Ch]
pop edi
fstp dword ptr [ecx]
mov ecx, dword ptr [esp + 02Ch]
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
