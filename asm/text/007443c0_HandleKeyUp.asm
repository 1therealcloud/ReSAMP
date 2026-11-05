.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b724de:byte
extern unk_b72cc8:byte
extern unk_b72ec8:byte
extern unk_b72eca:byte
extern unk_b72ecc:byte
extern unk_b72ece:byte
extern unk_b72ed0:byte
extern unk_b72ed2:byte
extern unk_b72ed4:byte
extern unk_b72ed6:byte
extern unk_b72ed8:byte
extern unk_b72eda:byte
extern unk_b72edc:byte
extern unk_b72ede:byte
extern unk_b72ee0:byte
extern unk_b72ee2:byte
extern unk_b72ee4:byte
extern unk_b72ee6:byte
extern unk_b72ee8:byte
extern unk_b72eea:byte
extern unk_b72eec:byte
extern unk_b72eee:byte
extern unk_b72ef0:byte
extern unk_b72ef2:byte
extern unk_b72ef4:byte
extern unk_b72ef6:byte
extern unk_b72ef8:byte
extern unk_b72efa:byte
extern unk_b72efc:byte
extern unk_b72efe:byte
extern unk_b72f00:byte
extern unk_b72f02:byte
extern unk_b72f04:byte
extern unk_b72f06:byte
extern unk_b72f08:byte
extern unk_b72f0a:byte
extern unk_b72f0c:byte
extern unk_b72f0e:byte
extern unk_b72f10:byte
extern unk_b72f12:byte
extern unk_b72f14:byte
extern unk_b72f16:byte
extern unk_b72f18:byte
extern unk_b72f1a:byte
extern unk_b72f1c:byte
extern unk_b72f1e:byte
public _HandleKeyUp
public loc_7443fb
public loc_744407
public loc_744413
public loc_74441f
public loc_74442b
public loc_744437
public loc_744443
public loc_74444f
public loc_74445b
public loc_744467
public loc_744473
public loc_74447f
public loc_74448b
public loc_744497
public loc_7444a3
public loc_7444af
public loc_7444bb
public loc_7444c7
public loc_7444d3
public loc_7444df
public loc_7444eb
public loc_7444f7
public loc_744503
public loc_74450f
public loc_74451b
public loc_744527
public loc_744533
public loc_74453f
public loc_74454b
public loc_744557
public loc_744563
public loc_74456f
public loc_74457b
public loc_744584
public loc_74458d
public loc_744596
public loc_74459f
public loc_7445a8
public loc_7445b1
public loc_7445ba
public loc_7445c3
public loc_7445cc
public loc_7445d5
public loc_7445de
public loc_7445e7
public loc_7445f1
public loc_744601
public loc_744617
public loc_744622
public loc_74462c
public loc_744637
public loc_744641
public loc_74464c
public loc_744656
public loc_744661
public loc_744674
public loc_744687
public loc_74469a
public loc_7446ad
public loc_7446c0
public loc_7446d3
public loc_7446e6
public loc_7446f9
public loc_74470c
public loc_74471f
public loc_744732
public loc_744745
public loc_744758
public loc_74476b
public loc_744781
public loc_744790
public loc_744798
.text segment byte public use32 'CODE'
_HandleKeyUp:
push ebx
xor ebx, ebx
push ebx
call near ptr _ZN4CPad6GetPadEi
push 1
call near ptr _ZN4CPad6GetPadEi
mov ecx, dword ptr [esp + 010h]
mov ecx, dword ptr [ecx]
add esp, 8
cmp ecx, 0420h
db 0Fh,084h,0ABh,03h,00h,00h ; je 0x744790
lea edx, [ecx - 03E8h]
cmp edx, 037h
db 0Fh,087h,0FDh,01h,00h,00h ; ja 0x7445f1
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x744798]
dd offset loc_744798
loc_7443fb:
mov word ptr ds:[unk_b72ec8], bx
jmp near ptr loc_744601
loc_744407:
mov word ptr ds:[unk_b72eca], bx
jmp near ptr loc_744601
loc_744413:
mov word ptr ds:[unk_b72ecc], bx
jmp near ptr loc_744601
loc_74441f:
mov word ptr ds:[unk_b72ece], bx
jmp near ptr loc_744601
loc_74442b:
mov word ptr ds:[unk_b72ed0], bx
jmp near ptr loc_744601
loc_744437:
mov word ptr ds:[unk_b72ed2], bx
jmp near ptr loc_744601
loc_744443:
mov word ptr ds:[unk_b72ed4], bx
jmp near ptr loc_744601
loc_74444f:
mov word ptr ds:[unk_b72ed6], bx
jmp near ptr loc_744601
loc_74445b:
mov word ptr ds:[unk_b72ed8], bx
jmp near ptr loc_744601
loc_744467:
mov word ptr ds:[unk_b72eda], bx
jmp near ptr loc_744601
loc_744473:
mov word ptr ds:[unk_b72edc], bx
jmp near ptr loc_744601
loc_74447f:
mov word ptr ds:[unk_b72ee2], bx
jmp near ptr loc_744601
loc_74448b:
mov word ptr ds:[unk_b72eee], bx
jmp near ptr loc_744601
loc_744497:
mov word ptr ds:[unk_b72ef0], bx
jmp near ptr loc_744601
loc_7444a3:
mov word ptr ds:[unk_b72ef2], bx
jmp near ptr loc_744601
loc_7444af:
mov word ptr ds:[unk_b72ef4], bx
jmp near ptr loc_744601
loc_7444bb:
mov word ptr ds:[unk_b72ef6], bx
jmp near ptr loc_744601
loc_7444c7:
mov word ptr ds:[unk_b72ef8], bx
jmp near ptr loc_744601
loc_7444d3:
mov word ptr ds:[unk_b72efa], bx
jmp near ptr loc_744601
loc_7444df:
mov word ptr ds:[unk_b72efc], bx
jmp near ptr loc_744601
loc_7444eb:
mov word ptr ds:[unk_b72efe], bx
jmp near ptr loc_744601
loc_7444f7:
mov word ptr ds:[unk_b72f00], bx
jmp near ptr loc_744601
loc_744503:
mov word ptr ds:[unk_b72f02], bx
jmp near ptr loc_744601
loc_74450f:
mov word ptr ds:[unk_b72ee4], bx
jmp near ptr loc_744601
loc_74451b:
mov word ptr ds:[unk_b72ee6], bx
jmp near ptr loc_744601
loc_744527:
mov word ptr ds:[unk_b72ee8], bx
jmp near ptr loc_744601
loc_744533:
mov word ptr ds:[unk_b72eec], bx
jmp near ptr loc_744601
loc_74453f:
mov word ptr ds:[unk_b72eea], bx
jmp near ptr loc_744601
loc_74454b:
mov word ptr ds:[unk_b72f0a], bx
jmp near ptr loc_744601
loc_744557:
mov word ptr ds:[unk_b72ede], bx
jmp near ptr loc_744601
loc_744563:
mov word ptr ds:[unk_b72ee0], bx
jmp near ptr loc_744601
loc_74456f:
mov word ptr ds:[unk_b72f04], bx
jmp near ptr loc_744601
loc_74457b:
mov word ptr ds:[unk_b72f06], bx
jmp short loc_744601
loc_744584:
mov word ptr ds:[unk_b72f08], bx
jmp short loc_744601
loc_74458d:
mov word ptr ds:[unk_b72f0c], bx
jmp short loc_744601
loc_744596:
mov word ptr ds:[unk_b72f10], bx
jmp short loc_744601
loc_74459f:
mov word ptr ds:[unk_b72f0e], bx
jmp short loc_744601
loc_7445a8:
mov word ptr ds:[unk_b72f12], bx
jmp short loc_744601
loc_7445b1:
mov word ptr ds:[unk_b72f14], bx
jmp short loc_744601
loc_7445ba:
mov word ptr ds:[unk_b72f16], bx
jmp short loc_744601
loc_7445c3:
mov word ptr ds:[unk_b72f18], bx
jmp short loc_744601
loc_7445cc:
mov word ptr ds:[unk_b72f1a], bx
jmp short loc_744601
loc_7445d5:
mov word ptr ds:[unk_b72f1c], bx
jmp short loc_744601
loc_7445de:
mov word ptr ds:[unk_b72f1e], bx
jmp short loc_744601
loc_7445e7:
mov word ptr [ecx*2 + unk_b724de], bx
jmp short loc_744601
loc_7445f1:
cmp ecx, 0FFh
jge short loc_744601
mov word ptr [ecx*2 + unk_b72cc8], bx
loc_744601:
cmp byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE], bl
je near ptr loc_744790
cmp ecx, 044h
je short loc_744617
cmp ecx, 041h
jne short loc_744622
loc_744617:
mov word ptr [eax + 078h], bx
mov eax, 1
pop ebx
ret
loc_744622:
cmp ecx, 057h
je short loc_74462c
cmp ecx, 053h
jne short loc_744637
loc_74462c:
mov word ptr [eax + 07Ah], bx
mov eax, 1
pop ebx
ret
loc_744637:
cmp ecx, 04Ah
je short loc_744641
cmp ecx, 047h
jne short loc_74464c
loc_744641:
mov word ptr [eax + 07Ch], bx
mov eax, 1
pop ebx
ret
loc_74464c:
cmp ecx, 059h
je short loc_744656
cmp ecx, 048h
jne short loc_744661
loc_744656:
mov word ptr [eax + 07Eh], bx
mov eax, 1
pop ebx
ret
loc_744661:
cmp ecx, 05Ah
jne short loc_744674
mov word ptr [eax + 080h], bx
mov eax, 1
pop ebx
ret
loc_744674:
cmp ecx, 058h
jne short loc_744687
mov word ptr [eax + 082h], bx
mov eax, 1
pop ebx
ret
loc_744687:
cmp ecx, 043h
jne short loc_74469a
mov word ptr [eax + 084h], bx
mov eax, 1
pop ebx
ret
loc_74469a:
cmp ecx, 056h
jne short loc_7446ad
mov word ptr [eax + 086h], bx
mov eax, 1
pop ebx
ret
loc_7446ad:
cmp ecx, 04Fh
jne short loc_7446c0
mov word ptr [eax + 088h], bx
mov eax, 1
pop ebx
ret
loc_7446c0:
cmp ecx, 04Ch
jne short loc_7446d3
mov word ptr [eax + 08Ah], bx
mov eax, 1
pop ebx
ret
loc_7446d3:
cmp ecx, 04Bh
jne short loc_7446e6
mov word ptr [eax + 08Ch], bx
mov eax, 1
pop ebx
ret
loc_7446e6:
cmp ecx, 03Bh
jne short loc_7446f9
mov word ptr [eax + 08Eh], bx
mov eax, 1
pop ebx
ret
loc_7446f9:
cmp ecx, 042h
jne short loc_74470c
mov word ptr [eax + 090h], bx
mov eax, 1
pop ebx
ret
loc_74470c:
cmp ecx, 04Eh
jne short loc_74471f
mov word ptr [eax + 092h], bx
mov eax, 1
pop ebx
ret
loc_74471f:
cmp ecx, 04Dh
jne short loc_744732
mov word ptr [eax + 094h], bx
mov eax, 1
pop ebx
ret
loc_744732:
cmp ecx, 02Ch
jne short loc_744745
mov word ptr [eax + 096h], bx
mov eax, 1
pop ebx
ret
loc_744745:
cmp ecx, 02Eh
jne short loc_744758
mov word ptr [eax + 098h], bx
mov eax, 1
pop ebx
ret
loc_744758:
cmp ecx, 02Fh
jne short loc_74476b
mov word ptr [eax + 09Ah], bx
mov eax, 1
pop ebx
ret
loc_74476b:
cmp ecx, 0417h
jne short loc_744781
mov word ptr [eax + 09Ch], bx
mov eax, 1
pop ebx
ret
loc_744781:
cmp ecx, 041Ah
jne short loc_744790
mov word ptr [eax + 09Eh], bx
loc_744790:
mov eax, 1
pop ebx
ret
nop
loc_744798:
dd offset loc_7443fb
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_7445e7
dd offset loc_744407
dd offset loc_744413
dd offset loc_74441f
dd offset loc_74442b
dd offset loc_744437
dd offset loc_744443
dd offset loc_74444f
dd offset loc_74445b
dd offset loc_744467
dd offset loc_744473
dd offset loc_74450f
dd offset loc_74451b
dd offset loc_74453f
dd offset loc_744527
dd offset loc_74448b
dd offset loc_744497
dd offset loc_7444a3
dd offset loc_7444af
dd offset loc_7444bb
dd offset loc_7444c7
dd offset loc_74447f
dd offset loc_7444d3
dd offset loc_7444df
dd offset loc_7444eb
dd offset loc_7444f7
dd offset loc_744503
dd offset loc_744533
dd offset loc_744557
dd offset loc_744563
dd offset loc_74456f
dd offset loc_74457b
dd offset loc_744584
dd offset loc_74454b
dd offset loc_74458d
dd offset loc_74459f
dd offset loc_744596
dd offset loc_7445a8
dd offset loc_7445b1
dd offset loc_7445ba
dd offset loc_7445c3
dd offset loc_7445cc
dd offset loc_7445d5
dd offset loc_7445de
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
