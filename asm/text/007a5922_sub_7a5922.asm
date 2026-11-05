.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7a55eb:near
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7a5922
public loc_7a5947
public loc_7a5970
public loc_7a5983
.text segment byte public use32 'CODE'
sub_7a5922:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0140h]
test eax, eax
je short loc_7a5970
mov ecx, dword ptr [esi + 030h]
and ecx, 0FFFFh
cmp ecx, 0104h
je short loc_7a5947
mov eax, 080004005h
pop esi
ret
loc_7a5947:
push dword ptr [esi + 0134h]
mov ecx, esi
push eax
call near ptr sub_7a55eb
push 0FFFDh
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl short loc_7a5983
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a5983
loc_7a5970:
push dword ptr [esi + 0138h]
mov ecx, esi
push dword ptr [esi + 0144h]
call near ptr sub_7a55eb
loc_7a5983:
pop esi
ret
.text ends
end
