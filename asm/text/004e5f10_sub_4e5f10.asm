.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern gGlobalSpeechContextNextPlayTime:byte
extern sub_4e4600:near
extern unk_b61400:byte
extern unk_b61404:byte
extern unk_b61408:byte
extern unk_b6140c:byte
extern unk_b61410:byte
extern unk_b61414:byte
public sub_4e5f10
public loc_4e5f40
public loc_4e5f52
public loc_4e5f66
public loc_4e5f6c
public loc_4e5f8d
public loc_4e5f9d
public loc_4e5fa3
public loc_4e5fbc
public loc_4e5fc4
public loc_4e5fd0
public loc_4e5ff6
public loc_4e5ffc
public loc_4e6007
public loc_4e6046
public loc_4e6050
public loc_4e6058
.text segment byte public use32 'CODE'
sub_4e5f10:
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE]
push ebp
mov ebp, dword ptr [esp + 8]
or edx, 0FFFFFFFFh
test al, al
push esi
mov esi, dword ptr ds:[unk_b61408]
je short loc_4e5f6c
push ebp
call near ptr sub_4e4600
test al, al
jne short loc_4e5f6c
cmp bp, 0153h
jle short loc_4e5f40
cmp bp, 0167h
jl short loc_4e5f6c
loc_4e5f40:
mov eax, dword ptr ds:[unk_b61410]
add eax, 0294h
cmp ecx, eax
jne short loc_4e5f52
mov edx, esi
jmp short loc_4e5f66
loc_4e5f52:
mov eax, dword ptr ds:[unk_b6140c]
add eax, 0294h
cmp ecx, eax
jne short loc_4e5f6c
mov edx, dword ptr ds:[unk_b61404]
loc_4e5f66:
cmp dx, -1
jne short loc_4e5fa3
loc_4e5f6c:
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE]
test al, al
je short loc_4e5fc4
push ebp
call near ptr sub_4e4600
test al, al
jne short loc_4e5fc4
cmp bp, 0153h
jle short loc_4e5f8d
cmp bp, 0167h
jl short loc_4e5fc4
loc_4e5f8d:
mov eax, dword ptr ds:[unk_b61400]
add eax, 0294h
cmp ecx, eax
jne short loc_4e5f9d
mov edx, esi
loc_4e5f9d:
cmp dx, -1
je short loc_4e5fc4
loc_4e5fa3:
movsx ecx, dx
imul ecx, ecx, 01Ch
cmp word ptr [ecx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 4
je short loc_4e5fbc
pop esi
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebp
ret 4
loc_4e5fbc:
pop esi
mov ax, dx
pop ebp
ret 4
loc_4e5fc4:
push ebx
movsx ebx, word ptr ds:[unk_b61414]
push edi
xor esi, esi
nop
loc_4e5fd0:
movsx eax, si
add eax, ebx
cdq
mov edi, 5
idiv edi
mov edi, edx
movsx edx, di
imul edx, edx, 01Ch
cmp word ptr [edx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 0
je short loc_4e5ff6
inc esi
cmp si, 5
jl short loc_4e5fd0
loc_4e5ff6:
cmp si, 5
jne short loc_4e6007
loc_4e5ffc:
pop edi
pop ebx
pop esi
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebp
ret 4
loc_4e6007:
movsx eax, di
inc eax
cdq
mov esi, 5
idiv esi
test bp, bp
mov word ptr ds:[unk_b61414], dx
jl short loc_4e6058
cmp bp, 0168h
jge short loc_4e6058
cmp bp, 0153h
jle short loc_4e6046
cmp bp, 0167h
jge short loc_4e6046
add ebp, 0FFFFFEACh
movsx eax, bp
mov eax, dword ptr [ecx + eax*4 + 0B4h]
jmp short loc_4e6050
loc_4e6046:
movsx ecx, bp
mov eax, dword ptr [ecx*4 + gGlobalSpeechContextNextPlayTime]
loc_4e6050:
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb short loc_4e5ffc
loc_4e6058:
mov ax, di
pop edi
pop ebx
pop esi
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
