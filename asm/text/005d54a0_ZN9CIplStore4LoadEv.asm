.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN9CIplStore18RemoveIplAndIgnoreEi:near
extern _ZN9CIplStore19RequestIplAndIgnoreEi:near
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore4LoadEv
public loc_5d54c0
public loc_5d54d2
public loc_5d54d6
public loc_5d54f9
public loc_5d550d
public loc_5d5510
.text segment byte public use32 'CODE'
_ZN9CIplStore4LoadEv:
sub esp, 8
push ebx
push esi
push edi
lea eax, [esp + 010h]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
mov ebx, 1
mov edi, 034h
nop
loc_5d54c0:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov ecx, dword ptr [eax + 4]
cmp byte ptr [ebx + ecx*1], 0
jns short loc_5d54d2
xor esi, esi
jmp short loc_5d54d6
loc_5d54d2:
mov esi, dword ptr [eax]
add esi, edi
loc_5d54d6:
lea edx, [esp + 0Fh]
push 1
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
test esi, esi
je short loc_5d5510
mov al, byte ptr [esp + 0Fh]
test al, al
je short loc_5d54f9
push ebx
call near ptr _ZN9CIplStore19RequestIplAndIgnoreEi
jmp short loc_5d550d
loc_5d54f9:
mov al, byte ptr [esi + 02Dh]
test al, al
je short loc_5d5510
mov al, byte ptr [esi + 02Fh]
test al, al
je short loc_5d5510
push ebx
call near ptr _ZN9CIplStore18RemoveIplAndIgnoreEi
loc_5d550d:
add esp, 4
loc_5d5510:
add edi, 034h
inc ebx
cmp edi, 03400h
jb short loc_5d54c0
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
