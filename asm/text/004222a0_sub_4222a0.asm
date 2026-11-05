.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN14CDamageManager14SetWheelStatusEij:near
extern _ZN5CBike19PlaceOnRoadProperlyEv:near
extern _ZN9CColStore18HasCollisionLoadedERK7CVectori:near
public sub_4222a0
public loc_4222e1
public loc_4222e4
public loc_422310
public loc_422321
public loc_422323
public loc_422333
public loc_422336
public loc_422368
.text segment byte public use32 'CODE'
sub_4222a0:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 040h]
test ah, 040h
je short loc_422321
cmp byte ptr [esi + 04A4h], 2
jne short loc_422321
mov eax, dword ptr [esi + 0594h]
cmp eax, 5
je short loc_422321
cmp eax, 4
je short loc_422321
cmp eax, 3
je short loc_422321
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 3
jne short loc_422323
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4222e1
add eax, 030h
jmp short loc_4222e4
loc_4222e1:
lea eax, [esi + 4]
loc_4222e4:
push 0
push eax
call near ptr _ZN9CColStore18HasCollisionLoadedERK7CVectori
add esp, 8
test al, al
jne short loc_422321
mov al, byte ptr [esi + 036h]
and al, 7
or al, 060h
mov byte ptr [esi + 036h], al
mov eax, dword ptr [esi + 0594h]
test eax, eax
jne short loc_422321
push edi
xor edi, edi
add esi, 05A0h
loc_422310:
push 0
push edi
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
inc edi
cmp edi, 3
jle short loc_422310
pop edi
loc_422321:
pop esi
ret
loc_422323:
cmp al, 0Ch
jne short loc_422321
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_422333
add eax, 030h
jmp short loc_422336
loc_422333:
lea eax, [esi + 4]
loc_422336:
push 0
push eax
call near ptr _ZN9CColStore18HasCollisionLoadedERK7CVectori
add esp, 8
test al, al
je short loc_422321
mov cl, byte ptr [esi + 036h]
mov eax, dword ptr [esi + 0590h]
and cl, 7
or cl, 018h
test eax, eax
mov byte ptr [esi + 036h], cl
je short loc_422368
cmp eax, 9
jne short loc_422321
mov ecx, esi
pop esi
jmp near ptr _ZN5CBike19PlaceOnRoadProperlyEv
loc_422368:
mov ecx, esi
pop esi
jmp near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
.text ends
end
