.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern aInt_house:byte
extern aInt_office:byte
extern aInt_shop:byte
extern unk_b5d4b0:byte
public sub_5950d0
public loc_5950f4
public loc_595107
public loc_59511a
public loc_59511e
public loc_59513f
public loc_59514f
.text segment byte public use32 'CODE'
sub_5950d0:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0BAh]
test al, al
jne short loc_59514f
mov al, byte ptr [esi + 0Eh]
test al, al
jne short loc_5950f4
push offset aInt_house
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
jmp short loc_59511e
loc_5950f4:
cmp al, 1
jne short loc_595107
push offset aInt_shop
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
jmp short loc_59511e
loc_595107:
cmp al, 2
jne short loc_59511a
push offset aInt_office
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
jmp short loc_59511e
loc_59511a:
mov eax, dword ptr [esp + 4]
loc_59511e:
mov ecx, eax
shl ecx, 5
cmp byte ptr [ecx + unk_b5d4b0], 1
je short loc_59513f
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop esi
pop ecx
ret
loc_59513f:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0BAh], 1
loc_59514f:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
