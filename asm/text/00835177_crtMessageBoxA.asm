.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetProcAddress@8:byte
extern __imp__LoadLibraryA@4:byte
extern aGetactivewindo:byte
extern aGetlastactivep:byte
extern aGetprocesswind:byte
extern aGetuserobjecti:byte
extern aMessageboxa:byte
extern aUser32_dll:byte
extern unk_c9ac08:byte
extern unk_c9ac14:byte
extern unk_c9afa0:byte
extern unk_c9afa4:byte
extern unk_c9afa8:byte
extern unk_c9afac:byte
extern unk_c9afb0:byte
public ___crtMessageBoxA
public loc_8351f7
public loc_835223
public loc_835232
public loc_835236
public loc_83523c
public loc_83525b
public loc_83526b
.text segment byte public use32 'CODE'
___crtMessageBoxA:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
xor ebx, ebx
cmp dword ptr ds:[unk_c9afa0], ebx
push esi
push edi
jne short loc_8351f7
push offset aUser32_dll
call dword ptr ds:[__imp__LoadLibraryA@4]
mov edi, eax
cmp edi, ebx
je near ptr loc_835232
mov esi, dword ptr ds:[__imp__GetProcAddress@8]
push offset aMessageboxa
push edi
call esi
test eax, eax
mov dword ptr ds:[unk_c9afa0], eax
je short loc_835232
push offset aGetactivewindo
push edi
call esi
push offset aGetlastactivep
push edi
mov dword ptr ds:[unk_c9afa4], eax
call esi
cmp dword ptr ds:[unk_c9ac08], 2
mov dword ptr ds:[unk_c9afa8], eax
jne short loc_8351f7
push offset aGetuserobjecti
push edi
call esi
test eax, eax
mov dword ptr ds:[unk_c9afb0], eax
je short loc_8351f7
push offset aGetprocesswind
push edi
call esi
mov dword ptr ds:[unk_c9afac], eax
loc_8351f7:
mov eax, dword ptr ds:[unk_c9afac]
test eax, eax
je short loc_83523c
call eax
test eax, eax
je short loc_835223
lea ecx, [ebp - 4]
push ecx
push 0Ch
lea ecx, [ebp - 010h]
push ecx
push 1
push eax
call dword ptr ds:[unk_c9afb0]
test eax, eax
je short loc_835223
test byte ptr [ebp - 8], 1
jne short loc_83523c
loc_835223:
cmp dword ptr ds:[unk_c9ac14], 4
jb short loc_835236
or byte ptr [ebp + 012h], 020h
jmp short loc_83525b
loc_835232:
xor eax, eax
jmp short loc_83526b
loc_835236:
or byte ptr [ebp + 012h], 4
jmp short loc_83525b
loc_83523c:
mov eax, dword ptr ds:[unk_c9afa4]
test eax, eax
je short loc_83525b
call eax
mov ebx, eax
test ebx, ebx
je short loc_83525b
mov eax, dword ptr ds:[unk_c9afa8]
test eax, eax
je short loc_83525b
push ebx
call eax
mov ebx, eax
loc_83525b:
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
push ebx
call dword ptr ds:[unk_c9afa0]
loc_83526b:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
