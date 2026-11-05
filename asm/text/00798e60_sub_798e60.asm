.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_79277d:near
extern sub_794f4f:near
extern sub_798d2f:near
public sub_798e60
public loc_798eaf
public loc_798eb4
public loc_798ec0
.text segment byte public use32 'CODE'
sub_798e60:
push esi
push edi
push dword ptr [esp + 0Ch]
mov edi, ecx
call near ptr sub_798d2f
mov esi, eax
test esi, esi
je short loc_798eaf
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_798eaf
cmp dword ptr [eax + 4], 8
jne short loc_798eaf
push eax
mov ecx, edi
call near ptr sub_79277d
test eax, eax
je short loc_798eaf
lea eax, [esi + 030h]
push eax
mov eax, dword ptr [esi + 020h]
mov eax, dword ptr [eax + 8]
add eax, 010h
push eax
push dword ptr [esp + 018h]
mov ecx, edi
call near ptr sub_794f4f
mov edi, eax
test edi, edi
jl short loc_798eb4
xor edi, edi
jmp short loc_798eb4
loc_798eaf:
mov edi, 080004005h
loc_798eb4:
test esi, esi
je short loc_798ec0
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_798ec0:
mov eax, edi
pop edi
pop esi
ret 8
.text ends
end
