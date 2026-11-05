.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN7CMatrixD2Ev:near
extern _ZN8CAESound11SetPositionE7CVector:near
extern _eh_handler_4e4d10:near
public _ZN27CAEPedlessSpeechAudioEntity16UpdateParametersEP8CAESounds
public loc_4e4d9f
public loc_4e4dcc
public loc_4e4dcf
public loc_4e4deb
.text segment byte public use32 'CODE'
_ZN27CAEPedlessSpeechAudioEntity16UpdateParametersEP8CAESounds:
push -1
push offset _eh_handler_4e4d10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
xor edx, edx
push esi
push edi
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 04Ch], edx
movsx eax, word ptr [ecx + 0A8h]
imul eax, eax, 01Ch
or esi, 0FFFFFFFFh
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
cmp word ptr [esp + 064h], si
mov dword ptr [esp + 058h], edx
jne short loc_4e4d9f
mov byte ptr [ecx + 098h], dl
mov word ptr [eax], dx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
mov word ptr [eax + 0Ch], si
mov word ptr [eax + 0Eh], si
mov dword ptr [eax + 010h], edx
mov word ptr [eax + 014h], si
mov word ptr [eax + 016h], si
mov byte ptr [eax + 019h], dl
mov byte ptr [eax + 01Ah], dl
mov byte ptr [eax + 018h], dl
mov dword ptr [ecx + 0A0h], edx
mov word ptr [ecx + 0A4h], si
mov word ptr [ecx + 0A6h], si
mov word ptr [ecx + 0A8h], si
mov byte ptr [ecx + 09Ch], dl
jmp short loc_4e4deb
loc_4e4d9f:
mov word ptr [eax], 5
cmp byte ptr [ecx + 09Bh], dl
jne short loc_4e4deb
mov edi, dword ptr [esp + 060h]
cmp dword ptr [edi + 0Ch], 034h
jne short loc_4e4deb
mov ecx, dword ptr [ecx + 0114h]
cmp ecx, edx
je short loc_4e4deb
mov eax, dword ptr [ecx + 014h]
cmp eax, edx
je short loc_4e4dcc
add eax, 030h
jmp short loc_4e4dcf
loc_4e4dcc:
lea eax, [ecx + 4]
loc_4e4dcf:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN8CAESound11SetPositionE7CVector
loc_4e4deb:
lea ecx, [esp + 8]
mov dword ptr [esp + 058h], esi
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 050h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 054h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
