.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGarages14MessageEndTimeE:byte
extern _ZN8CGarages15MessageIDStringE:byte
extern _ZN8CGarages16MessageStartTimeE:byte
extern _ZN8CGarages21MessageNumberInStringE:byte
extern _ZN8CGarages22MessageNumberInString2E:byte
public _ZN8CGarages14TriggerMessageEPcsts
public loc_447b90
public loc_447bb4
public loc_447bb8
public loc_447bbd
public loc_447bfa
public loc_447c03
public loc_447c1a
public loc_447c35
.text segment byte public use32 'CODE'
_ZN8CGarages14TriggerMessageEPcsts:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, offset _ZN8CGarages15MessageIDStringE
mov ecx, edi
push ebx
mov edi, edi
loc_447b90:
mov al, byte ptr [ecx]
mov bl, byte ptr [esi]
mov dl, al
cmp al, bl
jne short loc_447bb8
test dl, dl
je short loc_447bb4
mov al, byte ptr [ecx + 1]
mov bl, byte ptr [esi + 1]
mov dl, al
cmp al, bl
jne short loc_447bb8
add ecx, 2
add esi, 2
test dl, dl
jne short loc_447b90
loc_447bb4:
xor ecx, ecx
jmp short loc_447bbd
loc_447bb8:
sbb ecx, ecx
sbb ecx, -1
loc_447bbd:
test ecx, ecx
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop ebx
jne short loc_447bfa
mov ecx, dword ptr ds:[_ZN8CGarages16MessageStartTimeE]
cmp esi, ecx
jb short loc_447bfa
cmp esi, dword ptr ds:[_ZN8CGarages14MessageEndTimeE]
ja short loc_447bfa
mov edx, esi
sub edx, ecx
cmp edx, 01F4h
jbe short loc_447c35
movzx ecx, word ptr [esp + 014h]
lea eax, [esi - 01F4h]
mov dword ptr ds:[_ZN8CGarages16MessageStartTimeE], eax
add ecx, eax
jmp short loc_447c1a
loc_447bfa:
mov edx, offset _ZN8CGarages15MessageIDStringE
mov eax, edi
sub edx, edi
loc_447c03:
mov cl, byte ptr [eax]
mov byte ptr [eax + edx*1], cl
inc eax
test cl, cl
jne short loc_447c03
movzx ecx, word ptr [esp + 014h]
mov dword ptr ds:[_ZN8CGarages16MessageStartTimeE], esi
add ecx, esi
loc_447c1a:
movsx edx, word ptr [esp + 010h]
movsx eax, word ptr [esp + 018h]
mov dword ptr ds:[_ZN8CGarages14MessageEndTimeE], ecx
mov dword ptr ds:[_ZN8CGarages21MessageNumberInStringE], edx
mov dword ptr ds:[_ZN8CGarages22MessageNumberInString2E], eax
loc_447c35:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
