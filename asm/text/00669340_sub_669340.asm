.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_669340
public loc_669368
public loc_6693a7
public loc_6693b7
public loc_6693ba
public loc_6693d4
public loc_6693f5
.text segment byte public use32 'CODE'
sub_669340:
mov edx, dword ptr [ecx + 020h]
push esi
mov esi, dword ptr [edx]
cmp esi, 1
jne short loc_669368
mov eax, dword ptr [esp + 8]
add edx, 4
mov esi, dword ptr [edx]
mov ecx, eax
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 8
loc_669368:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jl near ptr loc_6693f5
cmp eax, 3
jg short loc_6693f5
mov eax, dword ptr [ecx + 024h]
test eax, eax
jne short loc_6693d4
mov eax, dword ptr [ecx + 010h]
test eax, eax
jle short loc_6693a7
lea eax, [esi + esi*2]
lea ecx, [edx + eax*4 - 8]
mov esi, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
loc_6693a7:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6693b7
lea ecx, [eax + 030h]
jmp short loc_6693ba
loc_6693b7:
add ecx, 4
loc_6693ba:
mov esi, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
loc_6693d4:
lea eax, [eax + eax*2]
lea ecx, [edx + eax*4 - 8]
mov esi, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
loc_6693f5:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], 0
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
