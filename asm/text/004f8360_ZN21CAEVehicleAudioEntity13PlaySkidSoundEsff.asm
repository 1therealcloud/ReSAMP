.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4f8360:near
extern sub_4f28a0:near
extern sub_4f29a0:near
extern sub_4f2cb0:near
extern unk_8cbcfc:byte
public _ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff
public loc_4f83cb
public loc_4f83ce
public loc_4f83fb
public loc_4f8407
public loc_4f841c
public loc_4f845b
public loc_4f845e
public loc_4f8495
public loc_4f84a0
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff:
push -1
push offset _eh_handler_4f8360
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebx
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 018h], 0
fld dword ptr [esp + 09Ch]
fadd dword ptr [esi + 0D8h]
mov ax, word ptr [esi + 0156h]
mov edi, dword ptr [esp + 094h]
cmp ax, di
fstp dword ptr [esp + 0Ch]
mov dword ptr [esp + 08Ch], 0
jne short loc_4f8407
or edi, 0FFFFFFFFh
cmp ax, di
je short loc_4f83fb
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4f83cb
lea eax, [ecx + 030h]
jmp short loc_4f83ce
loc_4f83cb:
add eax, 4
loc_4f83ce:
mov ecx, dword ptr [esp + 098h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esi + 0184h]
call near ptr sub_4f29a0
loc_4f83fb:
mov dword ptr [esp + 08Ch], edi
jmp near ptr loc_4f84a0
loc_4f8407:
cmp word ptr [esi + 020Ch], 0
je short loc_4f841c
lea ecx, [esi + 0184h]
call near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
loc_4f841c:
cmp di, -1
mov word ptr [esi + 0156h], di
je short loc_4f8495
push -1
push -1
push 03E8h
push 0C8h
push esi
lea ecx, [edi + 1]
push ecx
push edi
lea ebx, [esi + 0184h]
push 013h
mov ecx, ebx
call near ptr sub_4f28a0
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4f845b
add eax, 030h
jmp short loc_4f845e
loc_4f845b:
lea eax, [esi + 4]
loc_4f845e:
mov edx, dword ptr ds:[unk_8cbcfc]
mov ecx, dword ptr [esp + 098h]
push 0
push 03F800000h
push edx
mov edx, dword ptr [esp + 018h]
push ecx
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, ebx
call near ptr sub_4f2cb0
loc_4f8495:
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
loc_4f84a0:
lea ecx, [esp + 010h]
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 084h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
