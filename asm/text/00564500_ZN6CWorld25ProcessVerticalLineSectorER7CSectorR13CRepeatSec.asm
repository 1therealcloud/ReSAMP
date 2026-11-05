.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly:near
extern fOne:byte
public _ZN6CWorld25ProcessVerticalLineSectorER7CSectorR13CRepeatSectorRK8CColLineR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
public loc_564540
public loc_564563
public loc_564589
public loc_5645af
public loc_5645d5
public loc_5645ee
.text segment byte public use32 'CODE'
_ZN6CWorld25ProcessVerticalLineSectorER7CSectorR13CRepeatSectorRK8CColLineR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:
push ecx
mov al, byte ptr [esp + 01Ch]
test al, al
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 040h]
push edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [esp + 010h], 03F800000h
je short loc_564540
mov eax, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 018h]
push esi
push eax
push edi
lea ecx, [esp + 01Ch]
push ecx
push ebx
push ebp
push edx
call near ptr _ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly
add esp, 01Ch
loc_564540:
mov al, byte ptr [esp + 030h]
test al, al
je short loc_564563
mov eax, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 01Ch]
push esi
push eax
push edi
lea ecx, [esp + 01Ch]
push ecx
push ebx
push ebp
push edx
call near ptr _ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly
add esp, 01Ch
loc_564563:
mov al, byte ptr [esp + 034h]
test al, al
je short loc_564589
mov eax, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 01Ch]
push esi
push eax
push edi
lea ecx, [esp + 01Ch]
push ecx
push ebx
add edx, 4
push ebp
push edx
call near ptr _ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly
add esp, 01Ch
loc_564589:
mov al, byte ptr [esp + 038h]
test al, al
je short loc_5645af
mov eax, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 01Ch]
push esi
push eax
push edi
lea ecx, [esp + 01Ch]
push ecx
push ebx
add edx, 8
push ebp
push edx
call near ptr _ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly
add esp, 01Ch
loc_5645af:
mov al, byte ptr [esp + 03Ch]
test al, al
je short loc_5645d5
mov eax, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 018h]
push esi
push eax
push edi
lea ecx, [esp + 01Ch]
push ecx
push ebx
add edx, 4
push ebp
push edx
call near ptr _ZN6CWorld29ProcessVerticalLineSectorListER8CPtrListRK8CColLineR9CColPointRfRP7CEntitybP15CStoredCollPoly
add esp, 01Ch
loc_5645d5:
fld dword ptr [esp + 010h]
pop edi
fcomp dword ptr ds:[fOne]
pop esi
pop ebp
pop ebx
fnstsw ax
test ah, 5
jp short loc_5645ee
mov al, 1
pop ecx
ret
loc_5645ee:
xor al, al
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
