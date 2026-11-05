.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern MenuNumber:byte
extern _ZN11CMenuSystem16CurrentMenuInUseE:byte
extern _ZN11CMenuSystem9MenuInUseE:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN4CPad16GetAnaloguePadUpEv:near
extern _ZN4CPad18GetAnaloguePadDownEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern unk_b73146:byte
extern unk_b73148:byte
extern unk_b7317a:byte
extern unk_b733b6:byte
extern unk_b733b8:byte
extern unk_b733ea:byte
public _ZN11CMenuSystem17InputStandardMenuEh
public loc_580810
public loc_580820
public loc_580833
public loc_580838
public loc_580843
public loc_580850
public loc_580863
public loc_580868
public loc_5808a5
public loc_5808c3
public loc_5808d5
public loc_5808fd
public loc_580922
public loc_580945
public loc_580964
public loc_5809b6
public loc_5809c8
public loc_5809f0
public loc_580a10
public loc_580a3e
public loc_580a42
public loc_580a81
public loc_580a97
public loc_580abf
public loc_580ae0
public loc_580b06
public loc_580b1b
public loc_580b32
public loc_580b60
public loc_580b64
public loc_580b90
public loc_580bb6
public loc_580bcb
public loc_580bcc
.text segment byte public use32 'CODE'
_ZN11CMenuSystem17InputStandardMenuEh:
mov al, byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE]
test al, al
jge short loc_580810
mov al, 1
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], al
loc_580810:
movsx ecx, al
mov dl, byte ptr [ecx + MenuNumber]
test dl, dl
jne short loc_580838
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_580820:
test al, al
jle short loc_580833
dec al
movsx edx, al
mov cl, byte ptr [edx + MenuNumber]
test cl, cl
je short loc_580820
loc_580833:
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], al
loc_580838:
cmp al, 2
jl short loc_580843
xor al, al
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], al
loc_580843:
movsx ecx, al
mov dl, byte ptr [ecx + MenuNumber]
test dl, dl
jne short loc_580868
loc_580850:
cmp al, 2
jge short loc_580863
inc al
movsx edx, al
mov cl, byte ptr [edx + MenuNumber]
test cl, cl
je short loc_580850
loc_580863:
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], al
loc_580868:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 01Eh], 0
je short loc_5808a5
cmp word ptr [eax + 04Eh], 0
jne short loc_5808a5
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_5808a5
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_5808a5
push 03F800000h
push 0
push 2
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_5808a5:
push ebx
push esi
push 0
call near ptr _ZN4CPad6GetPadEi
mov bl, byte ptr [esp + 010h]
add esp, 4
cmp word ptr [eax + 020h], 0
je short loc_5808c3
cmp word ptr [eax + 050h], 0
je short loc_5808fd
loc_5808c3:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_5808d5
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_580945
loc_5808d5:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ea], 0
je short loc_580945
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7317a], 0
jne short loc_580945
loc_5808fd:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_580922
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_580922
push 03F800000h
push 0
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_580922:
movzx eax, bl
mov eax, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0415h]
movsx edx, cl
cmp byte ptr [edx + eax*1 + 03D6h], 0
je short loc_580945
mov byte ptr [eax + 0416h], cl
loc_580945:
movzx esi, bl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0416h]
cmp cl, byte ptr [eax + 0415h]
je short loc_580964
mov byte ptr [eax + 0416h], 09Dh
loc_580964:
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
cmp byte ptr [edx + 03F6h], 1
jbe near ptr loc_580bcc
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad16GetAnaloguePadUpEv
test al, al
jne short loc_5809f0
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F9h]
test cl, cl
je short loc_5809b6
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010h], 0
je short loc_5809b6
cmp word ptr [eax + 040h], 0
je short loc_5809f0
loc_5809b6:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_5809c8
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_580a42
loc_5809c8:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b6], 0
je short loc_580a42
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73146], 0
jne short loc_580a42
loc_5809f0:
push 03F800000h
push 0
push 3
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0415h]
loc_580a10:
dec cl
mov byte ptr [eax + 0415h], cl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0415h]
movsx edx, cl
mov bl, byte ptr [edx + eax*1 + 03D6h]
test bl, bl
je short loc_580a3e
lea edx, [edx + edx*4]
mov bl, byte ptr [eax + edx*2 + 041h]
test bl, bl
jne short loc_580a42
loc_580a3e:
test cl, cl
jge short loc_580a10
loc_580a42:
push edi
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad18GetAnaloguePadDownEv
test al, al
jne short loc_580abf
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F9h]
test cl, cl
je short loc_580a81
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 012h], 0
je short loc_580a81
cmp word ptr [eax + 042h], 0
je short loc_580abf
loc_580a81:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_580a97
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je near ptr loc_580b1b
loc_580a97:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b8], 0
je short loc_580b1b
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73148], 0
jne short loc_580b1b
loc_580abf:
push 03F800000h
push 0
push 3
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
inc byte ptr [eax + 0415h]
nop
loc_580ae0:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 0415h]
movsx ecx, dl
mov bl, byte ptr [ecx + eax*1 + 03D6h]
test bl, bl
je short loc_580b06
lea edi, [ecx + ecx*4]
mov bl, byte ptr [eax + edi*2 + 041h]
test bl, bl
jne short loc_580b1b
loc_580b06:
movzx edi, byte ptr [eax + 03F6h]
cmp ecx, edi
jge short loc_580b1b
inc dl
mov byte ptr [eax + 0415h], dl
jmp short loc_580ae0
loc_580b1b:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0415h]
test cl, cl
jge short loc_580b64
mov cl, byte ptr [eax + 03F6h]
loc_580b32:
dec cl
mov byte ptr [eax + 0415h], cl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0415h]
movsx edx, cl
mov bl, byte ptr [edx + eax*1 + 03D6h]
test bl, bl
je short loc_580b60
lea edx, [edx + edx*4]
mov bl, byte ptr [eax + edx*2 + 041h]
test bl, bl
jne short loc_580b64
loc_580b60:
test cl, cl
jge short loc_580b32
loc_580b64:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
movzx ecx, byte ptr [eax + 03F6h]
movsx edx, byte ptr [eax + 0415h]
cmp edx, ecx
jl short loc_580bcb
mov byte ptr [eax + 0415h], 0
jmp short loc_580b90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_580b90:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 0415h]
movsx ecx, dl
mov bl, byte ptr [ecx + eax*1 + 03D6h]
test bl, bl
je short loc_580bb6
lea edi, [ecx + ecx*4]
mov bl, byte ptr [eax + edi*2 + 041h]
test bl, bl
jne short loc_580bcb
loc_580bb6:
movzx edi, byte ptr [eax + 03F6h]
cmp ecx, edi
jge short loc_580bcb
inc dl
mov byte ptr [eax + 0415h], dl
jmp short loc_580b90
loc_580bcb:
pop edi
loc_580bcc:
pop esi
pop ebx
ret
db 090h
.text ends
end
