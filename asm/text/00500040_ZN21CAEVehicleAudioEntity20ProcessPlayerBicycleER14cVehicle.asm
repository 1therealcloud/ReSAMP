.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_4f60b0:near
extern sub_4f9710:near
extern unk_858c48:byte
extern unk_858c80:byte
extern unk_858c84:byte
extern unk_858cb0:byte
extern unk_85a310:byte
extern unk_8cbd5c:byte
extern unk_8cbd60:byte
extern unk_8cbd64:byte
extern unk_8cbebc:byte
extern unk_8cbec0:byte
extern unk_b6ba6c:byte
extern unk_b6ba70:byte
extern unk_b6bac9:byte
extern unk_b6bacc:byte
extern unk_b6bad0:byte
public _ZN21CAEVehicleAudioEntity20ProcessPlayerBicycleER14cVehicleParams
public loc_5000bf
public loc_5000e8
public loc_5000ee
public loc_500110
public loc_50012e
public loc_500136
public loc_50014f
public loc_5001c6
public loc_5001f8
public loc_500202
public loc_50029f
public loc_5002b7
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity20ProcessPlayerBicycleER14cVehicleParams:
sub esp, 0Ch
push esi
mov esi, ecx
xor eax, eax
mov ax, word ptr [esi + 0E0h]
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
push eax
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_5002b7
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebp + 010h]
fld dword ptr [ecx + 0818h]
push edi
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne short loc_5000bf
fld dword ptr ds:[unk_b6bad0]
fmul dword ptr [ecx + 0820h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5000bf
fld dword ptr ds:[unk_b6bacc]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5000bf
mov dword ptr ds:[unk_b6bacc], 040C00000h
loc_5000bf:
fld dword ptr ds:[unk_b6bacc]
fsub dword ptr ds:[unk_858cb0]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5000e8
fstp st(0)
mov dword ptr ds:[unk_b6bacc], 0
jmp short loc_5000ee
loc_5000e8:
fstp dword ptr ds:[unk_b6bacc]
loc_5000ee:
mov edx, dword ptr [ebp + 014h]
fld dword ptr [ebp + 01Ch]
fdiv dword ptr [edx + 058h]
movzx cx, byte ptr [ecx + 0804h]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_500110
fchs
loc_500110:
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 5
jp short loc_50012e
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_500136
fchs
jmp short loc_500136
loc_50012e:
fstp st(0)
fld qword ptr ds:[unk_85a310]
loc_500136:
fst dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_50014f
mov dword ptr [esp + 020h], 0
loc_50014f:
movsx eax, cx
mov dword ptr [esp + 010h], eax
push ecx
fild dword ptr [esp + 014h]
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c84]
fmul dword ptr [esp + 024h]
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
mov ecx, dword ptr [ebp + 010h]
add esp, 4
fadd dword ptr [esi + 0D8h]
fadd dword ptr ds:[unk_8cbebc]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_b6ba6c]
fmul dword ptr ds:[unk_858c48]
fld dword ptr ds:[unk_b6ba6c]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fadd dword ptr ds:[unk_8cbd5c]
fld dword ptr [ecx + 0648h]
fsin
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5001c6
fchs
loc_5001c6:
fmul dword ptr ds:[unk_8cbd60]
mov al, byte ptr [ecx + 0834h]
test al, al
fadd dword ptr ds:[fOne]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
je short loc_5001f8
mov ecx, dword ptr [esp + 020h]
push ecx
mov ecx, esi
call near ptr sub_4f60b0
fstp dword ptr [esp + 010h]
mov bl, 1
jmp short loc_500202
loc_5001f8:
mov dword ptr [esp + 010h], 0
xor bl, bl
loc_500202:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 01Ch]
fadd dword ptr [esi + 0D8h]
add esp, 4
xor ecx, ecx
fadd dword ptr ds:[unk_8cbec0]
mov cx, word ptr [esi + 0E0h]
push eax
push edi
fstp dword ptr [esp + 018h]
push 0
fld dword ptr ds:[unk_b6ba70]
fmul dword ptr [esp + 02Ch]
push ecx
fadd dword ptr ds:[unk_8cbd64]
push 1
mov ecx, esi
fstp dword ptr [esp + 034h]
call near ptr sub_4f9710
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
push edx
push eax
push 1
push ecx
push 2
mov ecx, esi
call near ptr sub_4f9710
test bl, bl
jne short loc_50029f
mov al, byte ptr ds:[unk_b6bac9]
test al, al
je short loc_50029f
xor edx, edx
mov dx, word ptr [esi + 0E0h]
push 03F800000h
push edi
push 1
mov ecx, esi
push edx
push 3
call near ptr sub_4f9710
loc_50029f:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [eax + 0820h]
pop edi
pop ebp
mov byte ptr ds:[unk_b6bac9], bl
mov dword ptr ds:[unk_b6bad0], ecx
pop ebx
loc_5002b7:
pop esi
add esp, 0Ch
ret 4
db 090h,090h
.text ends
end
