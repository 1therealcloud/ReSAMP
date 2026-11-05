.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1bed0:byte
public _Z25GxtCharToAsciiForSaveLoadPc
public loc_69f8d5
public loc_69f8f8
public loc_69f8fc
public loc_69f900
public loc_69f901
.text segment byte public use32 'CODE'
_Z25GxtCharToAsciiForSaveLoadPc:
mov ecx, dword ptr [esp + 4]
push ebx
xor ebx, ebx
xor edx, edx
cmp ecx, ebx
je short loc_69f901
push esi
mov esi, offset unk_c1bed0
sub esi, ecx
loc_69f8d5:
cmp edx, 0FFh
jg short loc_69f900
mov al, byte ptr [ecx]
db 03Ah,0C3h ; cmp al, bl
je short loc_69f900
cmp al, 07Fh
jae short loc_69f8f8
cmp al, 02Fh
je short loc_69f8f8
cmp al, 02Ah
je short loc_69f8f8
cmp al, 03Fh
je short loc_69f8f8
mov byte ptr [esi + ecx*1], al
jmp short loc_69f8fc
loc_69f8f8:
mov byte ptr [esi + ecx*1], 020h
loc_69f8fc:
inc edx
inc ecx
jne short loc_69f8d5
loc_69f900:
pop esi
loc_69f901:
mov byte ptr [edx + unk_c1bed0], bl
mov eax, offset unk_c1bed0
pop ebx
ret
db 090h,090h
.text ends
end
