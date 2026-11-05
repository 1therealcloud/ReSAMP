.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern __ftol2:near
extern _rand:near
extern aReacttovhcldam:byte
extern g_ikChainMan:byte
extern unk_858b14:byte
extern unk_859a90:byte
public sub_6d5490
public loc_6d5509
public loc_6d5513
public loc_6d552a
public loc_6d5539
public loc_6d559e
public loc_6d55a6
public loc_6d55b5
.text segment byte public use32 'CODE'
sub_6d5490:
push ecx
push ebx
push esi
push edi
mov esi, ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859a90]
call near ptr __ftol2
mov ebx, dword ptr [esp + 014h]
mov edi, 07D0h
sub edi, eax
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_6d5539
mov ecx, dword ptr [esi + 0464h]
test ecx, ecx
je short loc_6d5513
call near ptr _rand
cmp eax, 03FFFh
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
push 5
push edi
jge short loc_6d5509
mov eax, dword ptr [esi + 0464h]
mov ecx, dword ptr [esi + 0460h]
push eax
push ecx
jmp short loc_6d552a
loc_6d5509:
mov edx, dword ptr [esi + 0460h]
push ebx
push edx
jmp short loc_6d552a
loc_6d5513:
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
push 5
push edi
push ebx
push eax
loc_6d552a:
mov ecx, offset g_ikChainMan
push offset aReacttovhcldam
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_6d5539:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859a90]
call near ptr __ftol2
mov edi, 07D0h
sub edi, eax
mov eax, dword ptr [esi + 0464h]
test eax, eax
je short loc_6d55b5
call near ptr _rand
cmp eax, 03FFFh
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
push 5
push edi
jge short loc_6d559e
mov eax, dword ptr [esi + 0460h]
mov ecx, dword ptr [esi + 0464h]
push eax
push ecx
jmp short loc_6d55a6
loc_6d559e:
mov edx, dword ptr [esi + 0464h]
push ebx
push edx
loc_6d55a6:
mov ecx, offset g_ikChainMan
push offset aReacttovhcldam
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_6d55b5:
pop edi
pop esi
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h
.text ends
end
