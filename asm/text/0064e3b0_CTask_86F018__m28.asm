.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CCarEnterExit22IsPlayerToQuitCarEnterERK4CPedRK8CVehicleiP5CTask:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_46fe60:near
extern sub_649160:near
extern sub_64cda0:near
extern unk_863244:byte
extern unk_86fc84:byte
extern unk_86fc88:byte
public CTask_86F018__m28
public loc_64e3f1
public loc_64e46a
.text segment byte public use32 'CODE'
CTask_86F018__m28:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64e3f1
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_64e3f1
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [edi + 020h]
push ecx
push edx
push eax
push esi
call near ptr _ZN13CCarEnterExit22IsPlayerToQuitCarEnterERK4CPedRK8CVehicleiP5CTask
add esp, 010h
test al, al
je short loc_64e3f1
push 0CBh
mov ecx, edi
call near ptr sub_64cda0
pop edi
pop esi
ret 4
loc_64e3f1:
mov esi, dword ptr [edi + 8]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
test eax, eax
je short loc_64e46a
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0CBh
je short loc_64e46a
mov ecx, edi
call near ptr sub_649160
fld dword ptr [esi + 010h]
fsub dword ptr [edi + 0Ch]
lea ecx, [edi + 0Ch]
fld dword ptr [esi + 014h]
fsub dword ptr [ecx + 4]
fld dword ptr [esi + 018h]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_863244]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_64e46a
mov eax, dword ptr ds:[unk_86fc88]
mov edx, dword ptr ds:[unk_86fc84]
push 0
push eax
push edx
push ecx
mov ecx, esi
call near ptr sub_46fe60
loc_64e46a:
mov eax, dword ptr [edi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
