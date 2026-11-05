.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility20ConvertFromBytesToMSEjjt:near
public _ZN13CAEBankLoader21UpdateVirtualChannelsEP23tVirtualChannelSettingsPsS2_
public loc_4e0480
public loc_4e04ca
public loc_4e04ed
public loc_4e04f0
public loc_4e052d
public loc_4e0546
public loc_4e0558
public loc_4e056c
.text segment byte public use32 'CODE'
_ZN13CAEBankLoader21UpdateVirtualChannelsEP23tVirtualChannelSettingsPsS2_:
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
sub eax, esi
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 018h]
sub eax, esi
push edi
mov ebp, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], 012Ch
jmp short loc_4e0480
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_4e0480:
mov ax, word ptr [esi]
test ax, ax
jl near ptr loc_4e0558
mov cx, word ptr [esi + 0258h]
test cx, cx
jl near ptr loc_4e0558
mov edx, dword ptr [ebp]
movsx eax, ax
imul eax, eax, 012D4h
mov di, word ptr [eax + edx*1 + 010h]
cmp di, -1
je near ptr loc_4e0558
mov bx, word ptr [eax + edx*1 + 012h]
cmp cx, bx
jl short loc_4e04ca
test bx, bx
jge near ptr loc_4e0558
loc_4e04ca:
movsx ecx, cx
movsx ebx, bx
dec ebx
cmp ecx, ebx
lea ecx, [ecx + ecx*2]
lea eax, [eax + ecx*4]
lea ecx, [eax + edx*1]
jne short loc_4e04ed
movsx eax, di
lea edx, [eax + eax*2]
mov eax, dword ptr [ebp + 4]
mov eax, dword ptr [eax + edx*4 + 8]
jmp short loc_4e04f0
loc_4e04ed:
mov eax, dword ptr [ecx + 020h]
loc_4e04f0:
mov edx, dword ptr [ecx + 014h]
movzx ecx, word ptr [ecx + 01Ch]
push 1
sub eax, edx
push ecx
push eax
call near ptr _ZN15CAEAudioUtility20ConvertFromBytesToMSEjjt
movsx ecx, word ptr [esi + 0258h]
mov edx, dword ptr [ebp]
mov ebx, eax
movsx eax, word ptr [esi]
imul eax, eax, 012D4h
lea edi, [ecx + ecx*2 + 6]
lea edi, [eax + edi*4]
mov edi, dword ptr [edi + edx*1]
add esp, 0Ch
cmp edi, -1
jne short loc_4e052d
or eax, edi
jmp short loc_4e0546
loc_4e052d:
lea ecx, [ecx + ecx*2]
lea eax, [eax + ecx*4]
movzx ecx, word ptr [eax + edx*1 + 01Ch]
push 1
push ecx
add edi, edi
push edi
call near ptr _ZN15CAEAudioUtility20ConvertFromBytesToMSEjjt
add esp, 0Ch
loc_4e0546:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov word ptr [edx + esi*1], bx
mov word ptr [ecx + esi*1], ax
jmp short loc_4e056c
loc_4e0558:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
mov word ptr [edx + esi*1], 0FFFFh
mov word ptr [eax + esi*1], 0FFFFh
loc_4e056c:
mov eax, dword ptr [esp + 01Ch]
add esi, 2
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_4e0480
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
