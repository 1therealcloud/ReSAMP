.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlayerPed__StillCanRun:near
extern _ZN4CPad14SprintJustDownEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad9GetSprintEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fOne:byte
extern fZero:byte
extern unk_8d2460:byte
extern unk_8d2464:byte
extern unk_8d2468:byte
extern unk_8d246c:byte
extern unk_8d2470:byte
extern unk_8d2474:byte
extern unk_8d2478:byte
extern unk_8d247c:byte
public CPlayerPed__GetMovingSpeed
public loc_60a629
public loc_60a643
public loc_60a655
public loc_60a657
public loc_60a689
public loc_60a68b
public loc_60a6d4
public loc_60a716
public loc_60a757
public loc_60a75a
public loc_60a797
public loc_60a7ca
public loc_60a7de
public loc_60a803
public loc_60a810
.text segment byte public use32 'CODE'
CPlayerPed__GetMovingSpeed:
push ecx
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0480h]
test eax, eax
jne short loc_60a629
fld dword ptr ds:[fZero]
pop edi
pop ecx
ret 4
loc_60a629:
mov eax, dword ptr [edi + 0598h]
test eax, eax
push ebx
push ebp
push esi
jne short loc_60a643
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ebp, eax
jmp short loc_60a657
loc_60a643:
cmp eax, 1
jne short loc_60a655
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ebp, eax
jmp short loc_60a657
loc_60a655:
xor ebp, ebp
loc_60a657:
mov ecx, dword ptr [edi + 0480h]
mov al, byte ptr [ecx + 084h]
xor bl, bl
test al, al
jne short loc_60a68b
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_60a689
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60a68b
loc_60a689:
mov bl, 1
loc_60a68b:
mov ecx, ebp
call near ptr _ZN4CPad14SprintJustDownEv
test al, al
mov esi, dword ptr [esp + 018h]
je short loc_60a6d4
test bl, bl
je short loc_60a6d4
mov ecx, dword ptr [edi + 0480h]
mov eax, esi
shl eax, 5
fld dword ptr [eax + unk_8d2460]
fadd dword ptr [ecx + 01Ch]
fld dword ptr [eax + unk_8d2470]
fst dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jp near ptr loc_60a757
fstp st(0)
fld dword ptr [esp + 018h]
jmp near ptr loc_60a757
loc_60a6d4:
mov ecx, ebp
call near ptr _ZN4CPad9GetSprintEv
test al, al
je short loc_60a716
test bl, bl
je short loc_60a716
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [edi + 0480h]
mov eax, esi
shl eax, 5
fmul dword ptr [eax + unk_8d2464]
fsubr dword ptr [ecx + 01Ch]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60a757
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_60a757
loc_60a716:
mov ecx, dword ptr [edi + 0480h]
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60a75a
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edx, esi
shl edx, 5
fmul dword ptr [edx + unk_8d2468]
fsubr dword ptr [ecx + 01Ch]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60a757
fstp st(0)
fld dword ptr ds:[fZero]
loc_60a757:
fstp dword ptr [ecx + 01Ch]
loc_60a75a:
mov ecx, dword ptr [edi + 0480h]
fld dword ptr [ecx + 01Ch]
shl esi, 5
fcomp dword ptr [esi + unk_8d246c]
fld dword ptr [ecx + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_60a7de
fdiv dword ptr [esi + unk_8d246c]
mov eax, dword ptr [esi + unk_8d2478]
mov dword ptr [esp + 018h], eax
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60a810
loc_60a797:
mov edx, dword ptr [esp + 018h]
push edx
push 1
mov ecx, edi
call near ptr CPlayerPed__StillCanRun
test al, al
je short loc_60a803
fld dword ptr [esp + 010h]
fsub dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60a7ca
fstp st(0)
fld dword ptr ds:[fZero]
loc_60a7ca:
fmul dword ptr [esi + unk_8d247c]
pop esi
pop ebp
pop ebx
fadd dword ptr ds:[fOne]
pop edi
pop ecx
ret 4
loc_60a7de:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60a810
test bl, bl
je short loc_60a810
mov ecx, dword ptr [esi + unk_8d2474]
mov dword ptr [esp + 010h], 03F800000h
mov dword ptr [esp + 018h], ecx
jmp short loc_60a797
loc_60a803:
mov eax, dword ptr [edi + 0480h]
mov dword ptr [eax + 01Ch], 0
loc_60a810:
fld dword ptr ds:[fZero]
pop esi
pop ebp
pop ebx
pop edi
pop ecx
ret 4
db 090h,090h
.text ends
end
