.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN10Interior_c4ExitEv:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN17InteriorManager_c20ReturnInteriorToPoolEP10Interior_c:near
extern _ZN4CPed14IsPointerValidEv:near
extern _ZNK4CPed7IsAliveEv:near
extern g_interiorMan:byte
extern sub_44e1a0:near
extern sub_595160:near
extern unk_bb3d9c:byte
public _ZN15InteriorGroup_c4ExitEv
public loc_5952a0
public loc_5952b8
public loc_5952c3
public loc_5952e3
public loc_5952f0
public loc_5952f6
public loc_5952f8
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c4ExitEv:
push ebx
push ebp
push esi
mov ebp, ecx
push edi
lea esi, [ebp + 010h]
mov edi, 8
xor ebx, ebx
loc_5952a0:
mov ecx, dword ptr [esi]
cmp ecx, ebx
je short loc_5952b8
call near ptr _ZN10Interior_c4ExitEv
mov eax, dword ptr [esi]
push eax
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c20ReturnInteriorToPoolEP10Interior_c
loc_5952b8:
add esi, 4
dec edi
jne short loc_5952a0
xor edi, edi
lea esi, [ebp + 038h]
loc_5952c3:
mov ecx, dword ptr [esi]
cmp ecx, ebx
je short loc_5952f8
call near ptr _ZN4CPed14IsPointerValidEv
test al, al
je short loc_5952f0
mov ecx, dword ptr [esi]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_5952e3
mov byte ptr [edi + unk_bb3d9c], bl
loc_5952e3:
mov ecx, dword ptr [esi]
push ecx
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp short loc_5952f6
loc_5952f0:
mov byte ptr [edi + unk_bb3d9c], bl
loc_5952f6:
mov dword ptr [esi], ebx
loc_5952f8:
inc edi
add esi, 4
cmp edi, 010h
jl short loc_5952c3
movsx edx, byte ptr [ebp + 0Ch]
push edx
mov ecx, offset ThePaths
mov byte ptr [ebp + 036h], bl
call near ptr sub_44e1a0
pop edi
pop esi
mov ecx, ebp
pop ebp
pop ebx
jmp near ptr sub_595160
db 090h,090h
.text ends
end
